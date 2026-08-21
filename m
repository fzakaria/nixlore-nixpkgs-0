From: "poe84it" <poe84it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_6_6.nvidia_x11_legacy340
Date: Fri, 21 Aug 2026 05:15:22 +0000
Message-ID: <554929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554929
X-GitHub-Login: poe84it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

Configure the use of Nvidia Legacy 340
and set the Linux Kernel to 6.6, because it's broken from 6.7 onward:
https://github.com/NixOS/nixpkgs/blob/b18a4b905f8d028dc4476412e6d6891728695379/pkgs/os-specific/linux/nvidia-x11/default.nix#L287

---

minimal configuration to reproduce:

```nix
{
  config,
  pkgs,
  ...
}:
{
  boot.kernelPackages = pkgs.linuxPackages_6_6;
  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_340;
  hardware.nvidia.open = false;
  nixos.nixpkgs.config.nvidia.acceptLicense = true;
  services.xserver.videoDrivers = [ "nvidia" ];
}
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/dx17924dccydq91nmhp6wwgn5vwj8gsx-nvidia-x11-340.108-modsrc
source root is nvidia-x11-340.108-modsrc
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16 SHELL=/nix/store/rzl7zd3zx56vl7m55x1l49sr4xx2bb7y-bash-5.3p9/bin/bash CC=/nix/store/2limljgc50jy76vg388ldgggcjhhkhav-gcc-15.2.0/bin/gcc LD=/nix/store/7fpa17hpgqqs084lk08j0mwmc5xpbyf4-binutils-2.46/bin/ld AR=/nix/store/c7c0yarb87cv4jxlyr02dxryrlmyi232-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/c7c0yarb87cv4jxlyr02dxryrlmyi232-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/7fpa17hpgqqs084lk08j0mwmc5xpbyf4-binutils-2.46/bin/strip OBJCOPY=/nix/store/c7c0yarb87cv4jxlyr02dxryrlmyi232-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/c7c0yarb87cv4jxlyr02dxryrlmyi232-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/c7c0yarb87cv4jxlyr02dxryrlmyi232-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/c7c0yarb87cv4jxlyr02dxryrlmyi232-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/c7c0yarb87cv4jxlyr02dxryrlmyi232-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/25771zf6h2dryp8d3i65gyg17mmphy9v-binutils-wrapper-2.46/bin/ar HOSTLD=/nix/store/25771zf6h2dryp8d3i65gyg17mmphy9v-binutils-wrapper-2.46/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/dw3jrnxhk4gpv8h24q7f73q50ix0nxmm-linux-6.6.151-dev/lib/modules/6.6.151/build IGNORE_PREEMPT_RT_PRESENCE=1 SYSSRC=/nix/store/dw3jrnxhk4gpv8h24q7f73q50ix0nxmm-linux-6.6.151-dev/lib/modules/6.6.151/source SYSOUT=/nix/store/dw3jrnxhk4gpv8h24q7f73q50ix0nxmm-linux-6.6.151-dev/lib/modules/6.6.151/build MODLIB=\$\(out\)/lib/modules/6.6.151 DATE= TARGET_ARCH=x86_64
mkdir: cannot create directory 'conftest': Permission denied
touch: cannot touch 'conftest/macros.h': No such file or directory
touch: cannot touch 'conftest/functions.h': No such file or directory
touch: cannot touch 'conftest/symbols.h': No such file or directory
touch: cannot touch 'conftest/types.h': No such file or directory
touch: cannot touch 'conftest/generic.h': No such file or directory
touch: cannot touch 'conftest/headers.h': No such file or directory
mkdir: cannot create directory 'conftest': Permission denied
touch: cannot touch 'conftest/macros.h': No such file or directory
touch: cannot touch 'conftest/functions.h': No such file or directory
touch: cannot touch 'conftest/symbols.h': No such file or directory
touch: cannot touch 'conftest/types.h': No such file or directory
mkdir: cannot create directory 'conftest': Permission denied
touch: cannot touch 'conftest/generic.h': No such file or directory
touch: cannot touch 'conftest/macros.h': No such file or directory
touch: cannot touch 'conftest/headers.h': No such file or directory
mkdir: cannot create directory 'conftest': Permission denied
touch: cannot touch 'conftest/functions.h': No such file or directory
touch: cannot touch 'conftest/macros.h': No such file or directory
touch: cannot touch 'conftest/functions.h': No such file or directory
touch: cannot touch 'conftest/symbols.h': No such file or directory
touch: cannot touch 'conftest/symbols.h': No such file or directory
touch: cannot touch 'conftest/types.h': No such file or directory
touch: cannot touch 'conftest/types.h': No such file or directory
touch: cannot touch 'conftest/generic.h': No such file or directory
touch: cannot touch 'conftest/generic.h': No such file or directory
touch: cannot touch 'conftest/headers.h': No such file or directory
touch: cannot touch 'conftest/headers.h': No such file or directory
mkdir: cannot create directory 'conftest': Permission denied

Please run "make install" as root.

*** Failed super-user sanity check. Bailing out! ***
make: *** [/nix/store/dx17924dccydq91nmhp6wwgn5vwj8gsx-nvidia-x11-340.108-modsrc/nvidia-modules-common.mk:187: suser-sanity-check] Error 1
make: *** Waiting for unfinished jobs....
touch: cannot touch 'conftest/macros.h': No such file or directory
touch: cannot touch 'conftest/functions.h': No such file or directory
touch: cannot touch 'conftest/symbols.h': No such file or directory
touch: cannot touch 'conftest/types.h': No such file or directory
touch: cannot touch 'conftest/generic.h': No such file or directory
touch: cannot touch 'conftest/headers.h': No such file or directory
mkdir: cannot create directory 'conftest': Permission denied
touch: cannot touch 'conftest/macros.h': No such file or directory
touch: cannot touch 'conftest/functions.h': No such file or directory
touch: cannot touch 'conftest/symbols.h': No such file or directory
touch: cannot touch 'conftest/types.h': No such file or directory
touch: cannot touch 'conftest/generic.h': No such file or directory
touch: cannot touch 'conftest/headers.h': No such file or directory
mkdir: cannot create directory 'conftest': Permission denied
touch: cannot touch 'conftest/macros.h': No such file or directory
touch: cannot touch 'conftest/functions.h': No such file or directory
touch: cannot touch 'conftest/symbols.h': No such file or directory
touch: cannot touch 'conftest/types.h': No such file or directory
touch: cannot touch 'conftest/generic.h': No such file or directory
touch: cannot touch 'conftest/headers.h': No such file or directory
mkdir: cannot create directory 'conftest': Permission denied
touch: cannot touch 'conftest/macros.h': No such file or directory
touch: cannot touch 'conftest/functions.h': No such file or directory
touch: cannot touch 'conftest/symbols.h': No such file or directory
touch: cannot touch 'conftest/types.h': No such file or directory
touch: cannot touch 'conftest/generic.h': No such file or directory
touch: cannot touch 'conftest/headers.h': No such file or directory
mkdir: cannot create directory 'conftest': Permission denied
touch: cannot touch 'conftest/macros.h': No such file or directory
touch: cannot touch 'conftest/functions.h': No such file or directory
touch: cannot touch 'conftest/symbols.h': No such file or directory
touch: cannot touch 'conftest/types.h': No such file or directory
touch: cannot touch 'conftest/generic.h': No such file or directory
touch: cannot touch 'conftest/headers.h': No such file or directory
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.05 (Yarara), 26.05.20260818.c69ae8f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/3rv7ca7v7i9vabxm1rlb5hyqcha2p42j-source`

### Notify maintainers

@Kiskae @edwtjo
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
GitHub: https://github.com/NixOS/nixpkgs/issues/554929
