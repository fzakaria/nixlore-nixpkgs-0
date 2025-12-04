From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xpad-noone
Date: Thu, 04 Dec 2025 10:48:41 +0000
Message-ID: <467803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467803
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

use any 6.18 kernel with xpad-noone

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

TODO

### Relevant log output
something like

```console
error: Cannot build '/nix/store/8iy2fpzazkmsa2z89dzm807myrp9wdb3-xpad-noone-0-unstable-2024-01-10.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/3fcxl5v76293g2piy9b3visw9i83si9y-xpad-noone-0-unstable-2024-01-10
       Last 25 log lines:
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash CC=/nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-14.3.0/bin/gcc LD=/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar NM=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/nm STRIP=/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/strip OBJCOPY=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/objcopy OBJDUMP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/objdump READELF=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/readelf HOSTCC=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/cc HOSTCXX=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/c++ HOSTAR=/nix/store/0fq1mnfqjl9ain4jg5j56kl6h8bbmy1h-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/0fq1mnfqjl9ain4jg5j56kl6h8bbmy1h-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/rrbw29ka62dhl414zyryvz81f5m3pgfm-linux-6.18-rc1-dev/lib/modules/6.18.0-rc1-cachyos/build
       > make -C /nix/store/rrbw29ka62dhl414zyryvz81f5m3pgfm-linux-6.18-rc1-dev/lib/modules/6.18.0-rc1-cachyos/build M=/build/source modules
       > make[1]: Entering directory '/nix/store/rrbw29ka62dhl414zyryvz81f5m3pgfm-linux-6.18-rc1-dev/lib/modules/6.18.0-rc1-cachyos/build'
       > make[2]: Entering directory '/build/source'
       >   CC [M]  xpad.o
       > xpad.c: In function 'xpad_led_probe':
       > xpad.c:1144:24: error: implicit declaration of function 'ida_simple_get' [-Wimplicit-function-declaration]
       >  1144 |         xpad->pad_nr = ida_simple_get(&xpad_pad_seq, 0, 0, GFP_KERNEL);
       >       |                        ^~~~~~~~~~~~~~
       > xpad.c:1167:9: error: implicit declaration of function 'ida_simple_remove' [-Wimplicit-function-declaration]
       >  1167 |         ida_simple_remove(&xpad_pad_seq, xpad->pad_nr);
       >       |         ^~~~~~~~~~~~~~~~~
       > make[4]: *** [/nix/store/rrbw29ka62dhl414zyryvz81f5m3pgfm-linux-6.18-rc1-dev/lib/modules/6.18.0-rc1-cachyos/source/scripts/Makefile.build:287: xpad.o] Error 1
       > make[3]: *** [/nix/store/rrbw29ka62dhl414zyryvz81f5m3pgfm-linux-6.18-rc1-dev/lib/modules/6.18.0-rc1-cachyos/source/Makefile:2015: .] Error 2
       > make[2]: *** [/nix/store/rrbw29ka62dhl414zyryvz81f5m3pgfm-linux-6.18-rc1-dev/lib/modules/6.18.0-rc1-cachyos/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/source'
       > make[1]: *** [/nix/store/rrbw29ka62dhl414zyryvz81f5m3pgfm-linux-6.18-rc1-dev/lib/modules/6.18.0-rc1-cachyos/source/Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/rrbw29ka62dhl414zyryvz81f5m3pgfm-linux-6.18-rc1-dev/lib/modules/6.18.0-rc1-cachyos/build'
       > make: *** [Makefile:4: all] Error 2
       For full logs, run:
         nix log /nix/store/8iy2fpzazkmsa2z89dzm807myrp9wdb3-xpad-noone-0-unstable-2024-01-10.drv
error: Cannot build '/nix/store/23h1f5javm1207kgakqhcnxxf3yf2cg4-linux-6.18-rc1-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ky3ig9qfhdsglp3f5hrkll6pklkwp5nf-linux-6.18-rc1-modules
error: Cannot build '/nix/store/lazx2g6bnrkhj9cq5wik70wx7y9zxdfn-nixos-system-SER7-25.11.20251015.544961d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wafpz6hxncs70r8nbd1ix8bffvfjbnfn-nixos-system-SER7-25.11.20251015.544961d

```

### Additional context

similar module similar failure https://github.com/NixOS/nixpkgs/issues/467164

### System metadata

TODO

### Notify maintainers

@Cryolitia 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467803
