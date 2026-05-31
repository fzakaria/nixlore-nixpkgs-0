From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libkrunfw
Date: Sun, 31 May 2026 13:06:09 +0000
Message-ID: <526360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526360
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

Crossbuild `libkrunfw` for aarch64 from x86_64:

```
$ nix run nixpkgs/nixos-26.05#pkgsCross.aarch64-multiplatform.libkrunfw
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
patching file fs/dax.c
patching file mm/memory.c
patching file drivers/gpu/drm/virtio/virtgpu_vram.c
patching file drivers/gpu/drm/virtio/virtgpu_vram.c
patching file fs/fuse/file.c
patching file net/vmw_vsock/virtio_transport_common.c
patching file net/vmw_vsock/virtio_transport_common.c
patching file drivers/vhost/vsock.c
patching file include/linux/virtio_vsock.h
patching file net/vmw_vsock/virtio_transport_common.c
cp config-libkrunfw_x86_64 linux-6.12.76/.config
cd linux-6.12.76 ; make olddefconfig
make[1]: Entering directory '/build/source/linux-6.12.76'
  HOSTCC  scripts/basic/fixdep
/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash: line 1: gcc: command not found
make[3]: *** [scripts/Makefile.host:116: scripts/basic/fixdep] Error 127
make[2]: *** [/build/source/linux-6.12.76/Makefile:620: scripts_basic] Error 2
make[1]: *** [Makefile:224: __sub-make] Error 2
make[1]: Leaving directory '/build/source/linux-6.12.76'
make: *** [Makefile:94: linux-6.12.76] Error 2
```

### Additional context

It seems that Linux kernel requires `gcc` targeting the host. Maybe `gcc` could be added to `nativeBuildInputs`?

This failure breaks podman for aarch64 crosscompilation (podman can be crosscompiled in NixOS 25.11).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260528.ec942ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hmqgwax4s290mg1mi1g9vbabyjckr0db-lix-2.94.2/share`

### Notify maintainers

@NickCao @RossComputerGuy @nrabulinski 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526360
