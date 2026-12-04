From: "ColaHikari" <ColaHikari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s_1_35: 1.35.10+k3s1 -> 1.35.11+k3s1
Date: Fri, 04 Dec 2026 11:17:51 +0000
Message-ID: <597470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597470
X-GitHub-Login: ColaHikari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Update k3s_1_35 from 1.35.10+k3s1 to 1.35.11+k3s1.

Worth noting in this patch release: `pkg/deploy/controller.go` now treats any mtime at or before the first Unix second as immutable, instead of only mtime == 0. Nix's store pins file mtimes to `mtimeStore = 1`, so the previous check never fired on NixOS and updates to manifests under `/var/lib/rancher/k3s/server/manifests` were silently skipped when that directory links to `/nix/store` (k3s-io/k3s#14556, fixed in k3s-io/k3s#14836, backported in k3s-io/k3s#15067).

Changes:
- `versions.nix`: version/commit/hashes; `k3sRootVersion` 0.15.3 -> 0.15.4; `flannelVersion` v0.28.10 -> v0.28.11; `helmJobVersion` v0.13.3-build20261021 -> v0.14.0-build20261106; `containerd`, `cri-tools`, `kube-router`, `cri-dockerd` and the CNI plugins are unchanged
- `images-versions.json`: airgap image tarball URLs and hashes
- `chart-versions.nix`: traefik and traefik-crd 40.1.7+up40.1.0 -> 40.1.8+up40.1.0

###### Things done

- [x] Tested using sandboxing (`nix build .#k3s_1_35.goModules`) — the `goModules` fixed-output derivation builds, so `k3sRepoSha256` and `k3sVendorHash` are correct
- [x] Built on platform(s): aarch64-darwin (`goModules` plus the `k3sRoot` fetchzip; the full package depends on Linux-only tools such as iptables and nftables, so it is left to CI)
- [ ] Tested via one or more NixOS test(s)
- [ ] Tested compilation of all pkgs that depend on this change
- [ ] Tested execution of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

###### Maintainer notification

@rorosen @maevii

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597470
base-commit: 0324824d391a4e41433870897588d2e97cd8b812
