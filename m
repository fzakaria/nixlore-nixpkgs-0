From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rke2_1_37: init at 1.37.1+rke2r1
Date: Fri, 25 Sep 2026 13:41:37 +0000
Message-ID: <563724.r5318369692@nixpkgs.nixlore.dev>
In-Reply-To: <563724@nixpkgs.nixlore.dev>
References: <563724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563724#pullrequestreview-5318369692
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tests are failing (even ones for older versions), probably something to do with the builder changes?

```
machine # [  795.655330] rke2[4278]: time="2026-09-25T13:30:45Z" level=info msg="Server node token is available at /var/lib/rancher/rke2/server/token"
machine # [  795.655982] rke2[4278]: time="2026-09-25T13:30:45Z" level=info msg="To join server node to cluster: rke2 server -s https://10.0.2.15:9345 -t ${SERVER_NODE_TOKEN}"
machine # [  795.656809] rke2[4278]: time="2026-09-25T13:30:45Z" level=info msg="Agent node token is available at /var/lib/rancher/rke2/server/agent-token"
machine # [  795.657674] rke2[4278]: time="2026-09-25T13:30:45Z" level=info msg="To join agent node to cluster: rke2 agent -s https://10.0.2.15:9345 -t ${AGENT_NODE_TOKEN}"
machine # [  795.658583] rke2[4278]: time="2026-09-25T13:30:45Z" level=info msg="Wrote kubeconfig /etc/rancher/rke2/rke2.yaml"
machine # [  795.659246] rke2[4278]: time="2026-09-25T13:30:45Z" level=info msg="Run: rke2 kubectl"
machine # [  795.660445] rke2[4278]: time="2026-09-25T13:30:45Z" level=error msg="Sending HTTP/1.1 503 response to 127.0.0.1:36462: runtime core not ready"
machine # [  795.785455] rke2[4278]: time="2026-09-25T13:30:45Z" level=info msg="Running kube-proxy --cluster-cidr=10.42.0.0/16 --conntrack-max-per-core=0 --conntrack-tcp-timeout-close-wait=0s --conntrack-tcp-timeout-established=0s --healthz-bind-address=127.0.0.1 --hostname-override=machine --kubeconfig=/var/lib/rancher/rke2/agent/kubeproxy.kubeconfig --proxy-mode=iptables"
machine # [  815.589819] rke2[4278]: time="2026-09-25T13:31:05Z" level=info msg="Waiting for cri connection: rpc error: code = Unavailable desc = connection error: desc = \"transport: Error while dialing: dial unix /run/k3s/containerd/containerd.sock: connect: no such file or directory\""
machine # [  825.593633] rke2[4278]: time="2026-09-25T13:31:15Z" level=info msg="Failed to test etcd connection: failed to get etcd status: context deadline exceeded"
machine # [  826.009111] rke2[4278]: time="2026-09-25T13:31:15Z" level=warning msg="Failed to get image from endpoint: Get \"https://index.docker.io/v2/\": dial tcp: lookup index.docker.io on 10.0.2.3:53: read udp 10.0.2.15:34744->10.0.2.3:53: i/o timeout"
machine # [  826.009394] rke2[4278]: time="2026-09-25T13:31:15Z" level=error msg="Shutdown request received: \"failed to get runtime image index.docker.io/rancher/rke2-runtime:v1.37.0-rke2r1: all endpoints failed: Get \\\"https://index.docker.io/v2/\\\": dial tcp: lookup index.docker.io on 10.0.2.3:53: read udp 10.0.2.15:34744->10.0.2.3:53: i/o timeout\""
machine # [  826.029664] systemd[1]: rke2-server.service: Failed with result 'protocol'.
machine # [  826.030373] systemd[1]: Failed to start rke2 service.
```
