From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minikube: docker driver doesn't work
Date: Wed, 04 Mar 2026 21:40:37 +0000
Message-ID: <496177.c4000473599@nixpkgs.nixlore.dev>
In-Reply-To: <496177@nixpkgs.nixlore.dev>
References: <496177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496177#issuecomment-4000473599
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduced this in a NixOS VM with rootless Docker. Here's what's happening:

**Reproduction:** Built a minimal NixOS VM with `virtualisation.docker.rootless.enable = true` and minikube — the `remount-ro ... operation not permitted` error reproduces consistently. Passing `--container-runtime=containerd` (as recommended by the [minikube rootless docs](https://minikube.sigs.k8s.io/docs/drivers/docker/#Rootless%20Docker)) does **not** fix it.

**Root cause:** This is NixOS-specific. The kernel modules path on NixOS resolves through the Nix store:
```
/run/current-system/kernel-modules/lib/modules → /nix/store/...-linux-modules/lib/modules
```

In rootless Docker, rootlesskit sets up `/nix/store` as an overlay mount inside its user namespace. When minikube [bind-mounts this path](https://github.com/kubernetes/minikube/blob/master/pkg/drivers/kic/oci/oci.go#L114-L176) as `/lib/modules:ro` into the kicbase container, the mount source is on that Nix store overlay. Subsequently, `docker cp` (used to copy SSH keys into the container) calls Docker's `openContainerFS`, which tries to remount the overlay-backed path as read-only (`MS_REMOUNT | MS_RDONLY | MS_BIND`, flags `0x5021`). This remount fails in the rootless user namespace because the kernel doesn't allow changing mount flags of overlay-backed bind mounts without `CAP_SYS_ADMIN` in the init namespace.

I confirmed this by:
- **With** `-v /run/current-system/kernel-modules/lib/modules:/lib/modules:ro` → `docker cp` fails ❌
- **Without** that bind mount → `docker cp` succeeds ✅

**Workaround:** Use a non-rootless Docker daemon for minikube:
```bash
DOCKER_HOST=unix:///run/docker.sock minikube start --driver=docker
```
Or use a different driver entirely (`--driver=kvm2`, `--driver=qemu2`).

**Possible fix directions:**
- Docker/moby could handle overlay-backed mounts more gracefully in rootless mode during `openContainerFS` (upstream issue in moby/moby)
- Alternatively, rootlesskit on NixOS could be configured to not use an overlay for `/nix/store`, though this may not be trivial

This is not something that can be easily fixed in nixpkgs packaging alone — it requires changes in either Docker's rootless mount handling or in how rootlesskit manages the Nix store mount.

cc @AtkinsChang @Chili-Man
