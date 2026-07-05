From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-x11: legacy_580 fails to build with linux 7.1.2 due to missing linux/of_gpio.h
Date: Sun, 05 Jul 2026 12:25:17 +0000
Message-ID: <538659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538659
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

1. Use NixOS 26.05 with a recent nixos-26.05 revision, for example the revision that produced 26.05.20260704.a50de1b.
1. Use Linux kernel 7.1.2.

1. Configure NVIDIA to use the legacy 580 driver:

    ```nix
    {
      hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    
      # On older NVIDIA cards this is normally required.
      hardware.nvidia.open = false;
    }
    ```
1. Build the system:

    ```sh
    nix --extra-experimental-features 'nix-command flakes' build \
      --print-out-paths \
      '/etc/nixos#nixosConfigurations."nixos".config.system.build.toplevel' \
      --no-link
    ```
### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

N/A — no Hydra job exists for this unfree NVIDIA driver derivation.

### Relevant log output
```console
Local build failure from:

nix --extra-experimental-features 'nix-command flakes' build \
  --print-out-paths \
  '/etc/nixos#nixosConfigurations."nixos".config.system.build.toplevel' \
  --no-link

The relevant failing package is:

nvidia-kernel-modules-580.142-7.1.2

The failure is caused by NVIDIA 580.142 including a kernel header that is not available in the Linux 7.1.2 kernel headers:

error: Cannot build '/nix/store/qhipm7g4ic19mbb5nkh6n8rwzi4am2ma-nvidia-kernel-modules-580.142-7.1.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/vpc4p0398x4szphck6w3s6cw0yyhfbpl-nvidia-kernel-modules-580.142-7.1.2
       Last 25 log lines:
       > In file included from nvidia/nv.c:34:
       > ././common/inc/nv-linux.h:1747:10: fatal error: linux/of_gpio.h: No such file or directory
       >  1747 | #include <linux/of_gpio.h>
       >       |          ^~~~~~~~~~~~~~~~~
       > compilation terminated.
       > In file included from nvidia/nv-gpio.c:27:
       > ././common/inc/nv-linux.h:1747:10: fatal error: linux/of_gpio.h: No such file or directory
       >  1747 | #include <linux/of_gpio.h>
       >       |          ^~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/0x7v9ay36alv5vq42b4ldp4m82qi11mc-linux-7.1.2-dev/lib/modules/7.1.2/source/scripts/Makefile.build:289: nvidia/nv-platform-pm.o] Error 1
       > make[4]: *** [/nix/store/0x7v9ay36alv5vq42b4ldp4m82qi11mc-linux-7.1.2-dev/lib/modules/7.1.2/source/scripts/Makefile.build:289: nvidia/nv-gpio.o] Error 1
       > make[4]: *** [/nix/store/0x7v9ay36alv5vq42b4ldp4m82qi11mc-linux-7.1.2-dev/lib/modules/7.1.2/source/scripts/Makefile.build:289: nvidia/nv.o] Error 1
       > In file included from nvidia/nv-dsi-parse-panel-props.c:27:
       > ././common/inc/nv-linux.h:1747:10: fatal error: linux/of_gpio.h: No such file or directory
       >  1747 | #include <linux/of_gpio.h>
       >       |          ^~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/0x7v9ay36alv5vq42b4ldp4m82qi11mc-linux-7.1.2-dev/lib/modules/7.1.2/source/scripts/Makefile.build:289: nvidia/nv-dsi-parse-panel-props.o] Error 1
       > make[3]: *** [/nix/store/0x7v9ay36alv5vq42b4ldp4m82qi11mc-linux-7.1.2-dev/lib/modules/7.1.2/source/Makefile:2144: .] Error 2
       > make[2]: *** [/nix/store/0x7v9ay36alv5vq42b4ldp4m82qi11mc-linux-7.1.2-dev/lib/modules/7.1.2/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/nvidia-x11-580.142-modsrc'
       > make[1]: *** [Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/0x7v9ay36alv5vq42b4ldp4m82qi11mc-linux-7.1.2-dev/lib/modules/7.1.2/source'
       > make: *** [Makefile:138: modules] Error 2

The failure then propagates to the kernel modules and system derivation:

error: Cannot build '/nix/store/q8n2r5iabcwggxg1jzjy8i0kx6wcc85z-linux-7.1.2-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/knap1xv36r1z502gkikskgjqwpiip94j-linux-7.1.2-modules

error: Cannot build '/nix/store/y1f32zk94h1yfcg0i1gjr5a7c6g7wsfa-nixos-system-nixos-26.05.20260704.a50de1b.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kvafiq7pgv2y2p62k853ka32285cjpg1-nixos-system-nixos-26.
```
### Additional context

In NVIDIA proprietary driver package / kernel module build, so Hydra does not build it. The failure is locally reproducible, but there is no Hydra build for this derivation because unfree packages are not built by Hydra.

Local failing derivation:

/nix/store/qhipm7g4ic19mbb5nkh6n8rwzi4am2ma-nvidia-kernel-modules-580.142-7.1.

### System metadata

this path will be fetched (18.7 KiB download, 59.9 KiB unpacked):
  /nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux
copying path '/nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12, NixOS, 26.05 (Yarara), 26.05.20260618.e8210c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/zny1nwmq6v9bkmjgpqrgngy7n7653mfh-source`

### Notify maintainers

cc @Kiskae @edwtjo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/538659
