From: "wiwiwa" <wiwiwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kubernetes: kube-apiserver restarted every 30 minutes
Date: Sun, 17 Aug 2025 10:31:08 +0000
Message-ID: <434442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434442
X-GitHub-Login: wiwiwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

kube-apiserver was restarted every 30 miniutes. After troubleshooting, found that:
* it was certmgr service which restarted the service
* certmgr checks SAN of actual certificate, and [compare](https://github.com/cloudflare/certmgr/blob/master/cert/verification.go#L12) it with [request.hosts of certmgr spec](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/cluster/kubernetes/pki.nix#L254)
  * but SAN of actual cert does not exist

Please refer logs of this bug report

### Steps to reproduce

set `services.kubernetes.roles = [ "master" "node" ]` in /etc/nixos/configuration.nix, and rebuild system

### Expected behaviour

kube-apiserver only get restarted by certmgr when cert expires

### Screenshots

_No response_

### Relevant log output
```console
$ journalctl -u kube-apiserver --grep "Stopping"
...
Aug 17 15:38:33 brvx-dc-7 systemd[1]: Stopping Kubernetes APIServer Service...
Aug 17 16:09:34 brvx-dc-7 systemd[1]: Stopping Kubernetes APIServer Service...
Aug 17 16:40:34 brvx-dc-7 systemd[1]: Stopping Kubernetes APIServer Service...
Aug 17 17:11:34 brvx-dc-7 systemd[1]: Stopping Kubernetes APIServer Service...

$ journalctl --since "2025-08-17 15:38:00" -u certmgr | more
Aug 17 15:38:33 brvx-dc-7 certmgr[2873]: time="2025-08-17T15:38:33+08:00" level=info msg=
"spec /nix/store/qi4x0iw82sy2x5nv5xjwg72l707138jl-certmgr.d/serviceAccount.json is needs
refresh: spec DNS name has changed"
...
Aug 17 15:38:33 brvx-dc-7 certmgr[2873]: time="2025-08-17T15:38:33+08:00" level=info msg=
"persisting PKI for file backend: CA=<nil>, cert=/var/lib/kubernetes/secrets/kube-apiserv
er-kubelet-client.pem, key=/var/lib/kubernetes/secrets/kube-apiserver-kubelet-client-key.
pem"
Aug 17 15:38:33 brvx-dc-7 certmgr[2873]: time="2025-08-17T15:38:33+08:00" level=info msg=
"invoking command notification of systemctl restart \\\n  kube-apiserver.service \\\n  ku
be-controller-manager.service\n"
Aug 17 15:38:33 brvx-dc-7 certmgr[2873]: time="2025-08-17T15:38:33+08:00" level=info msg=
"invoking command notification of systemctl restart kube-proxy.service"
Aug 17 15:38:33 brvx-dc-7 certmgr[2873]: time="2025-08-17T15:38:33+08:00" level=info msg=
"invoking command notification of systemctl restart kube-controller-manager.service"
Aug 17 15:38:33 brvx-dc-7 certmgr[2873]: time="2025-08-17T15:38:33+08:00" level=info msg=
"invoking command notification of systemctl restart kube-apiserver.service"

$ cat /nix/store/qi4x0iw82sy2x5nv5xjwg72l707138jl-certmgr.d/apiserverKubeletClient.json | grep DNS
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.05 (Warbler), 25.05.20250718.f01fe91`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/4878dzkl1bdxv6wqavzy7bdracvl9q16-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434442
