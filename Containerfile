FROM scratch as shared

COPY / /

FROM quay.io/fedora/fedora-bootc:43

RUN --mount=type=bind,from=shared,src=/,dst=/shared \
    dnf install -y $(jq -r .packages[] /shared/packages.json) && \
    dnf clean all && \
    rm -rf /var/cache/* && \
    rm -rf /var/lib/* && \
    rm -rf /var/log/* 

RUN systemctl enable cockpit.socket firewalld.service tuned.service && \
    firewall-offline-cmd --add-service=cockpit

RUN bootc container lint --no-truncate
