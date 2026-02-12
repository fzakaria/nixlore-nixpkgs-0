From: "jdev082" <jdev082@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-x11
Date: Thu, 12 Feb 2026 22:45:32 +0000
Message-ID: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947
X-GitHub-Login: jdev082
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

1. Attempt to update a system with an NVIDIA GPU on NixOS 25.11 with latest kernel (6.19)
2. NVIDIA driver fails to build

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
nvidia-x> building '/nix/store/qbpwj6wwmbai1mlbwqqjkrpvjff8pwdg-nvidia-x11-580.119.02-6.19.drv'
nvidia-x> Running phase: unpackPhase
nvidia-x> Creating directory NVIDIA-Linux-x86_64-580.119.02
nvidia-x> Verifying archive integrity... OK
nvidia-x> Uncompressing NVIDIA Accelerated Graphics Driver for Linux-x86_64 580.119.02....................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................
nvidia-x> source root is NVIDIA-Linux-x86_64-580.119.02
nvidia-x> setting SOURCE_DATE_EPOCH to timestamp 1765185114 of file "NVIDIA-Linux-x86_64-580.119.02/sandboxutils-filelist.json"
nvidia-x> Running phase: patchPhase
nvidia-x> Running phase: updateAutotoolsGnuConfigScriptsPhase
nvidia-x> Running phase: configurePhase
nvidia-x> no configure script, doing nothing
nvidia-x> Running phase: buildPhase
nvidia-x> Building linux driver against kernel: /nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev
nvidia-x> make[1]: Entering directory '/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source'
nvidia-x> make[2]: Entering directory '/build/NVIDIA-Linux-x86_64-580.119.02/kernel'
nvidia-x>   SYMLINK nvidia/nv-kernel.o
nvidia-x>   SYMLINK nvidia-modeset/nv-modeset-kernel.o
... various conf tests ...
nvidia-x>   CC [M]  nvidia/nv-platform.o
nvidia-x>   CC [M]  nvidia/nv-dsi-parse-panel-props.o
nvidia-x>   CC [M]  nvidia/nv-bpmp.o
nvidia-x>   CC [M]  nvidia/nv-gpio.o
nvidia-x> In file included from <command-line>:
nvidia-x> ././common/inc/nv-mm.h: In function 'nv_vm_flags_set':
nvidia-x> ././common/inc/nv-mm.h:209:25: error: 'struct vm_area_struct' has no member named '__vm_flags'; did you mean 'vm_flags'?
nvidia-x>   209 |     ACCESS_PRIVATE(vma, __vm_flags) |= flags;
nvidia-x>       |                         ^~~~~~~~~~
nvidia-x> /nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/include/linux/compiler_types.h:95:42: note: in definition of macro 'ACCESS_PRIVATE'
nvidia-x>    95 | # define ACCESS_PRIVATE(p, member) ((p)->member)
nvidia-x>       |                                          ^~~~~~
nvidia-x> ././common/inc/nv-mm.h: In function 'nv_vm_flags_clear':
nvidia-x> ././common/inc/nv-mm.h:221:25: error: 'struct vm_area_struct' has no member named '__vm_flags'; did you mean 'vm_flags'?
nvidia-x>   221 |     ACCESS_PRIVATE(vma, __vm_flags) &= ~flags;
nvidia-x>       |                         ^~~~~~~~~~
nvidia-x> /nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/include/linux/compiler_types.h:95:42: note: in definition of macro 'ACCESS_PRIVATE'
nvidia-x>    95 | # define ACCESS_PRIVATE(p, member) ((p)->member)
nvidia-x>       |                                          ^~~~~~
nvidia-x> In file included from <command-line>:
nvidia-x> ././common/inc/nv-mm.h: In function 'nv_vm_flags_set':
nvidia-x> ././common/inc/nv-mm.h:209:25: error: 'struct vm_area_struct' has no member named '__vm_flags'; did you mean 'vm_flags'?
nvidia-x>   209 |     ACCESS_PRIVATE(vma, __vm_flags) |= flags;
nvidia-x>       |                         ^~~~~~~~~~
nvidia-x> /nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/include/linux/compiler_types.h:95:42: note: in definition of macro 'ACCESS_PRIVATE'
nvidia-x>    95 | # define ACCESS_PRIVATE(p, member) ((p)->member)
nvidia-x> ././common/inc/nv-mm.h:221:25: error: 'struct vm_area_struct' has no member named '__vm_flags'; did you mean 'vm_flnvidia-x> /nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/include/linux/compiler_types.hnvidia-x>    95 | # define ACCESS_PRIVATE(p, member) ((p)->member)
nvidia-x>       |                                          ^~~~~~
nvidia-x> In file included from <command-line>:
nvidia-x> ././common/inc/nv-mm.h: In function 'nv_vm_flags_set':
nvidia-x> ././common/inc/nv-mm.h:209:25: error: 'struct vm_area_struct' has no member named '__vm_flags'; did you mean 'vm_flags'?
nvidia-x>   209 |     ACCESS_PRIVATE(vma, __vm_flags) |= flags;
nvidia-x>       |                         ^~~~~~~~~~
nvidia-x> /nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/include/linux/compiler_types.h:95:42: note: in definition of macro 'ACCESS_PRIVATE'
nvidia-x>    95 | # define ACCESS_PRIVATE(p, member) ((p)->member)
nvidia-x>       |                                          ^~~~~~
nvidia-x> ././common/inc/nv-mm.h: In function 'nv_vm_flags_clear':
nvidia-x> ././common/inc/nv-mm.h:221:25: error: 'struct vm_area_struct' has no member named '__vm_flags'; did you mean 'vm_flags'?
nvidia-x>   221 |     ACCESS_PRIVATE(vma, __vm_flags) &= ~flags;
nvidia-x>       |                         ^~~~~~~~~~
nvidia-x> /nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/include/linux/compiler_types.h:95:42: note: in definition of macro 'ACCESS_PRIVATE'
nvidia-x>    95 | # define ACCESS_PRIVATE(p, member) ((p)->member)
nvidia-x>       |                                          ^~~~~~
nvidia-x> In file included from <command-line>:
nvidia-x> ././common/inc/nv-mm.h: In function 'nv_vm_flags_set':
nvidia-x> ././common/inc/nv-mm.h:209:25: error: 'struct vm_area_struct' has no member named '__vm_flags'; did you mean 'vm_flags'?
nvidia-x>   209 |     ACCESS_PRIVATE(vma, __vm_flags) |= flags;
nvidia-x>       |                         ^~~~~~~~~~
nvidia-x> /nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/include/linux/compiler_types.hnvidia-x> ././common/inc/nv-mm.h:221:25: error: 'struct vm_area_struct' has no member named '__vm_flags'; did you mean 'vm_flnvidia-x>       |                         ^~~~~~~~~~
nvidia-x> /nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/include/linux/compiler_types.h:95:42: note: in definition of macro 'ACCESS_PRIVATE'
nvidia-x>    95 | # define ACCESS_PRIVATE(p, member) ((p)->member)
nvidia-x>       |                                          ^~~~~~
nvidia-x> make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-dsi-parse-panel-props.o] Error 1
nvidia-x> make[4]: *** Waiting for unfinished jobs....
nvidia-x> make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-gpio.o] Error 1
nvidia-x> make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-platform.o] Error 1
nvidia-x> make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-bpmp.o] Error 1
nvidia-x> make[3]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:2055: .] Error 2
nvidia-x> make[2]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:248: __sub-make] Error 2
nvidia-x> make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-580.119.02/kernel'
nvidia-x> make[1]: *** [Makefile:248: __sub-make] Error 2
nvidia-x> make[1]: Leaving directory '/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source'
nvidia-x> make: *** [Makefile:138: modules] Error 2
error: Cannot build '/nix/store/qbpwj6wwmbai1mlbwqqjkrpvjff8pwdg-nvidia-x11-580.119.02-6.19.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/2kxdn30kj50c69ii32pcs1rjc4nqd4p3-nvidia-x11-580.119.02-6.19
         /nix/store/7va9rz0lxdqasi5r2licmfab8n9ahx41-nvidia-x11-580.119.02-6.19-bin
         /nix/store/8xrr0q86p1w0psa780fyr7fzj4ai62hc-nvidia-x11-580.119.02-6.19-firmware
         /nix/store/nf2325dq2m8jrs39pvhg07jnlhmhs2c8-nvidia-x11-580.119.02-6.19-lib32
       Last 25 log lines:
       > ././common/inc/nv-mm.h: In function 'nv_vm_flags_set':
       > ././common/inc/nv-mm.h:209:25: error: 'struct vm_area_struct' has no member named '__vm_flags'; did you mean 'vm_flags'?
       >   209 |     ACCESS_PRIVATE(vma, __vm_flags) |= flags;
       >       |                         ^~~~~~~~~~
       > /nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/include/linux/compiler_types.h:95:42: note: in definition of macro 'ACCESS_PRIVATE'
       >    95 | # define ACCESS_PRIVATE(p, member) ((p)->member)
       >       |                                          ^~~~~~
       > ././common/inc/nv-mm.h: In function 'nv_vm_flags_clear':
       > ././common/inc/nv-mm.h:221:25: error: 'struct vm_area_struct' has no member named '__vm_flags'; did you mean 'vm_flags'?
       >   221 |     ACCESS_PRIVATE(vma, __vm_flags) &= ~flags;
       >       |                         ^~~~~~~~~~
       > /nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/include/linux/compiler_types.h:95:42: note: in definition of macro 'ACCESS_PRIVATE'
       >    95 | # define ACCESS_PRIVATE(p, member) ((p)->member)
       >       |                                          ^~~~~~
       > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-dsi-parse-panel-props.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-gpio.o] Error 1
       > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-platform.o] Error 1
       > make[4]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia/nv-bpmp.o] Error 1
       > make[3]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:2055: .] Error 2
       > make[2]: *** [/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-580.119.02/kernel'
       > make[1]: *** [Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/361dzzj9ha849vvxlikyzizkica55hyl-linux-6.19-dev/lib/modules/6.19.0/source'
       > make: *** [Makefile:138: modules] Error 2
```
### Additional context

This package was being built alongside an update to Linux 6.19.0, the driver builds successfully with an older kernel (tested with 6.12).

https://github.com/NVIDIA/open-gpu-kernel-modules/issues/1021
https://discussion.fedoraproject.org/t/fedora-44-kernel-6-19-x-nvidia-akmod-cannot-be-built/181035

Supposedly a patch is available that fixes this?
https://github.com/NVIDIA/open-gpu-kernel-modules/issues/1021#issuecomment-3875691676

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7, NixOS, 25.11 (Xantusia), 25.11.20260130.63590ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/h8zcrjvwn0i1f6licsd41gb4brljiif7-source`

### Notify maintainers

@Kiskae @edwtjo
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489947
