From: "yuuzi41" <yuuzi41@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/decklink: cannot build the kernel module
Date: Sat, 19 Sep 2026 00:48:13 +0000
Message-ID: <564754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564754
X-GitHub-Login: yuuzi41
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Cannot rebuild NixOS when `hardware.decklink.enable = true;` and use linux-zen.

As far as I observed, It happens due to the deprecation of `strncpy` in Linux after version 7.2.
Blackmagic Desktop Video 16.0, which is used by decklink module, assumes that the kernel should have `strncpy`, but strncpy have already been removed in linux-zen 7.2.6.

A candidate mitigation I think is to use Blackmagic Desktop Video 16.4, the latest one.
I saw that Blackmagic Desktop Video 16.4 use `strscpy_pad` if the kernel is newer than 7.2. that's why I guess it should fix this problem.

### Steps to reproduce

- enable  `hardware.decklink.enable = true;` and `boot.kernelPackages = pkgs.linuxKernel.packages.linux_zen;`
- rebuild with `nixos-rebuild switch`

### Expected behaviour

switch should be successfully finished if  `hardware.decklink.enable = true;` and `boot.kernelPackages = pkgs.linuxKernel.packages.linux_zen;`

### Screenshots

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/wdsjv6294s2pabgfm57rpbs0jln81hi5-decklink-16.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/d9ykk96zphaxvs05p904ay8ivqqp10jh-decklink-16.0
       Last 25 log lines:
       >   CC [M]  blackmagic_core.o
       >   CC [M]  blackmagic_lib.o
       >   CC [M]  blackmagic_dma.o
       >   CC [M]  blackmagic_gate.o
       > blackmagic_lib.c: In function 'dl_strncpy':
       > blackmagic_lib.c:313:16: error: implicit declaration of function 'strncpy' [-Wimplicit-function-declaration]
       >   313 |         return strncpy(s1, s2, n);
       >       |                ^~~~~~~
       > blackmagic_lib.c:66:1: note: include '<string.h>' or provide a declaration of 'strncpy'
       >    65 | #include "blackmagic_lib.h"
       >   +++ |+#include <string.h>
       >    66 |
       > blackmagic_lib.c:313:16: warning: incompatible implicit declaration of built-in function 'strncpy' [-Wbuiltin-declaration-mismatch]
       >   313 |         return strncpy(s1, s2, n);
       >       |                ^~~~~~~
       > blackmagic_lib.c:313:16: note: include '<string.h>' or provide a declaration of 'strncpy'
       > make[4]: *** [/nix/store/miijqppvmj5ij14b8iqz27n7aq4d3d2f-linux-zen-7.2.6-dev/lib/modules/7.2.6-zen2/source/scripts/Makefile.build:289: blackmagic_lib.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > make[3]: *** [/nix/store/miijqppvmj5ij14b8iqz27n7aq4d3d2f-linux-zen-7.2.6-dev/lib/modules/7.2.6-zen2/source/Makefile:2201: .] Error 2
       > make[2]: *** [/nix/store/miijqppvmj5ij14b8iqz27n7aq4d3d2f-linux-zen-7.2.6-dev/lib/modules/7.2.6-zen2/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/desktopvideo-16.0a14-x86_64/usr/src/blackmagic-16.0a14'
       > make[1]: *** [/nix/store/miijqppvmj5ij14b8iqz27n7aq4d3d2f-linux-zen-7.2.6-dev/lib/modules/7.2.6-zen2/source/Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/miijqppvmj5ij14b8iqz27n7aq4d3d2f-linux-zen-7.2.6-dev/lib/modules/7.2.6-zen2/build'
       > make: *** [Makefile:48: all] Error 2
       > make: Leaving directory '/build/desktopvideo-16.0a14-x86_64/usr/src/blackmagic-16.0a14'
       For full logs, run:
         nix log /nix/store/wdsjv6294s2pabgfm57rpbs0jln81hi5-decklink-16.0.drv
error: Cannot build '/nix/store/ivdl2yqf8zqra1ip2yz1wqbb3bdk6gpw-linux-zen-7.2.6-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/np5qf8v6f3xpx2ixc0yczbsxsk1hdvwg-linux-zen-7.2.6-modules
error: Cannot build '/nix/store/45xqjr9yvq8sg8dsf013vpvzy4yfbsa2-nixos-system-pc-26.05.20260918.261abe1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jysx96riqfqixgf9hpv78mhz8ggfyby3-nixos-system-pc-26.05.20260918.261abe1
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."pc".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

the below is a snippet of `Blackmagic_Desktop_Video_Linux_16.4/other/x86_64/desktopvideo-16.4a1-x86_64/usr/src/blackmagic-16.4a1/blackmagic_lib.c`
```
inline char *dl_strncpy(char *s1, const char *s2, unsigned int n)
{
#if KERNEL_VERSION_OR_LATER(7, 2, 0)
	strscpy_pad(s1, s2, n);
	return s1;
#else
	return strncpy(s1, s2, n);
#endif
}
```
the below is a snipped of `Blackmagic_Desktop_Video_Linux_16.0/other/x86_64/desktopvideo-16.0a14-x86_64/usr/src/blackmagic-16.0a14/blackmagic_lib.c`
```
inline char *dl_strncpy(char *s1, const char *s2, unsigned int n)
{
	return strncpy(s1, s2, n);
}
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.4-zen2, NixOS, 26.05 (Yarara), 26.05.20260918.261abe1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/bg398pmn6x0pdc5nnrjhpilzz6v5df59-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564754
