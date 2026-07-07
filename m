From: "mhkarimi1383" <mhkarimi1383@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidiaPackages.latest
Date: Tue, 07 Jul 2026 09:25:17 +0000
Message-ID: <539211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539211
X-GitHub-Login: mhkarimi1383
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Install it from master branch and use testing kernel

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/11jjg29m1jgk0kk7px3sz1d95fb10nbn-nvidia-kernel-modules-610.43.02-7.2-rc2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/vw1lv6fwfw06iccywsp6ck06ghf9pmrc-nvidia-kernel-modules-610.43.02-7.2-rc2
       Last 25 log lines:
       >   CC [M]  nvidia/nv-report-err.o
       >   CC [M]  nvidia/nv-rsync.o
       >   CC [M]  nvidia/nv-msi.o
       >   CC [M]  nvidia/nv-caps.o
       >   CC [M]  nvidia/nv-caps-imex.o
       >   CC [M]  nvidia/nv-clk.o
       >   CC [M]  nvidia/nv-host1x.o
       >   CC [M]  nvidia/nv_uvm_interface.o
       >   CC [M]  nvidia/libspdm_aead.o
       > nvidia/os-interface.c: In function 'os_get_current_process_name':
       > nvidia/os-interface.c:732:5: error: implicit declaration of function 'strncpy' [-Wimplicit-function-declaration]
       >   732 |     strncpy(buf, current->comm, len - 1);
       >       |     ^~~~~~~
       > nvidia/os-interface.c:39:1: note: 'strncpy' is defined in header '<string.h>'; this is probably fixable by adding '#include <string.h>'
       >    38 | #include <linux/sys_soc.h>
       >   +++ |+#include <string.h>
       >    39 |
       > make[4]: *** [/nix/store/n82a545dqhi0jhh7flag703x6y719kmm-linux-7.2-rc2-dev/lib/modules/7.2.0-rc2/source/scripts/Makefile.build:289: nvidia/os-interface.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > make[3]: *** [/nix/store/n82a545dqhi0jhh7flag703x6y719kmm-linux-7.2-rc2-dev/lib/modules/7.2.0-rc2/source/Makefile:2184: .] Error 2
       > make[2]: *** [/nix/store/n82a545dqhi0jhh7flag703x6y719kmm-linux-7.2-rc2-dev/lib/modules/7.2.0-rc2/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/nvidia-x11-610.43.02-modsrc'
       > make[1]: *** [Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/n82a545dqhi0jhh7flag703x6y719kmm-linux-7.2-rc2-dev/lib/modules/7.2.0-rc2/source'
       > make: *** [Makefile:115: modules] Error 2
       For full logs, run:
         nix log /nix/store/11jjg29m1jgk0kk7px3sz1d95fb10nbn-nvidia-kernel-modules-610.43.02-7.2-rc2.drv
error: Cannot build '/nix/store/pri98knlhrsndpl82nr1vkqqb3l5m7gl-linux-7.2-rc2-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ax5srp9asydfi5wpmdv61fpbb8hjfhmz-linux-7.2-rc2-modules
error: Build failed due to failed dependency
error: Cannot build '/nix/store/b4p0zv5qcbqk1f4gyv53jsf8q8mmwp2h-linux-7.2-rc2-modules-shrunk.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bmp95hfj7lz9lpf8xwydfh0x3lh0y1l2-linux-7.2-rc2-modules-shrunk
error: Cannot build '/nix/store/ildsralz1iyhv19g0s2cn29d0n1ksbwa-nixos-system-Karimihub-26.11.20260707.5f22a66.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jw96ic5scx6kyrvp9lcx0sgah9608k5r-nixos-system-Karimihub-26.11.20260707.5f22a66
error: Build failed due to failed dependency
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.0-rc6, NixOS, 26.11 (Zokor), 26.11.20260607.99765e5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/pvnzrav6cibg4jnil5lhzmndrm59iwqa-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/539211
