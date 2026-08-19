From: "xela-zone" <xela-zone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Wed, 19 Aug 2026 00:22:07 +0000
Message-ID: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125
X-GitHub-Login: xela-zone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

 1. Set the kernel package set to Linux 7.2 (or linuxPackages_latest) in your NixOS configuration:
`boot.kernelPackages = pkgs.linuxKernel.packages.linux_7_2;`

  2. Enable the NVIDIA open kernel module:
```
    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.nvidia.open = true;
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
nvidia/nv-vm.c:872:6: warning: no previous prototype for 'nv_destroy_page_pools' [-Wmissing-prototypes]
  872 | void nv_destroy_page_pools(void)
      |      ^~~~~~~~~~~~~~~~~~~~~
  CC [M]  nvidia/nv-report-err.o
  CC [M]  nvidia/nv-rsync.o
  CC [M]  nvidia/nv-msi.o
  CC [M]  nvidia/nv-caps.o
nvidia/os-interface.c: In function 'os_get_current_process_name':
nvidia/os-interface.c:764:5: error: implicit declaration of function 'strncpy' [-Wimplicit-function-declaration]
  764 |     strncpy(buf, current->comm, len - 1);
      |     ^~~~~~~
nvidia/os-interface.c:42:1: note: 'strncpy' is defined in header '<string.h>'; this is probably fixable by adding '#include <string.h>'
   41 | #include <linux/pid_namespace.h>
  +++ |+#include <string.h>
   42 | #if defined(CONFIG_LOCKDEP)
  CC [M]  nvidia/nv-caps-imex.o
  CC [M]  nvidia/nv-clk.o
make[5]: *** [/nix/store/wspyvii087y26q4jp83vvhp88x6m6wmz-linux-7.2-dev/lib/modules/7.2.0/source/scripts/Makefile.build:289: nvidia/os-interface.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/wspyvii087y26q4jp83vvhp88x6m6wmz-linux-7.2-dev/lib/modules/7.2.0/source/Makefile:2187: .] Error 2
make[3]: *** [/nix/store/wspyvii087y26q4jp83vvhp88x6m6wmz-linux-7.2-dev/lib/modules/7.2.0/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory '/build/source/kernel-open'
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/wspyvii087y26q4jp83vvhp88x6m6wmz-linux-7.2-dev/lib/modules/7.2.0/source'
make[1]: *** [Makefile:115: modules] Error 2
make[1]: Leaving directory '/build/source/kernel-open'
make: *** [Makefile:59: modules] Error 2
```
### Additional context

my personal dotfiles at reproduction:

https://codeberg.org/xela-zone/dotfiles/commit/ec19f62d64ab59a9c8ff2db8f9f71314662cb3a5

machine is xela-desktop .

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.7, NixOS, 26.05 (Yarara), 26.05.20260812.9f78f44`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/xela/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/xela/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/xela/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/xela/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/xela/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3rdl26142n3nrfark6z8zrih0aqlmggh-lix-2.94.2/share`
 - nixpkgs: `/nix/store/g7zjvyb4yam5yrjkgf3p6z63rmyqjcmj-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/554125
