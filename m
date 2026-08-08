From: "albertodonato" <albertodonato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nfci-nci: fail to build when enabled on 26.05
Date: Sat, 08 Aug 2026 11:35:21 +0000
Message-ID: <550459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550459
X-GitHub-Login: albertodonato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I have been using the `nfc-nci` module since 25.11, with no issue, and upgrade to 26.05 also didn't cause any issue.

At some point, trying to upgrade the system it started failing to build on `nixos-rebuild switch`, with the following error:
```
building the system configuration...
error: Cannot build '/nix/store/99916c719vyxlvn2dnxq4fz30g7nxa7j-nxp-pn5xx-0.4-unstable-2025-02-08-7.1.6.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/qciz1q5v736njhzihf83074zca8qd9kn-nxp-pn5xx-0.4-unstable-2025-02-08-7.1.6
       Last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/hnyi8hl8q6vsdqcdj5p7l02ja2a0mv3m-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/1sr8rmx4v0v994lkbzhwc1f0qr1gxxs9-bash-5.3p9/bin/bash CC=/nix/store/06i01ld530x5pnhy1wmz5rbs8491s9x8-gcc-15.2.0/bin/gcc LD=/nix/store/0ak73m7gnlzzn70shp4z620bgn7k638k-binutils-2.46/bin/ld AR=/nix/store/sf94i342x394ls6l9pfzrvh1f6dmhqzm-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/sf94i342x394ls6l9pfzrvh1f6dmhqzm-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/0ak73m7gnlzzn70shp4z620bgn7k638k-binutils-2.46/bin/strip OBJCOPY=/nix/store/sf94i342x394ls6l9pfzrvh1f6dmhqzm-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/sf94i342x394ls6l9pfzrvh1f6dmhqzm-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/sf94i342x394ls6l9pfzrvh1f6dmhqzm-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/sf94i342x394ls6l9pfzrvh1f6dmhqzm-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/sf94i342x394ls6l9pfzrvh1f6dmhqzm-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/b0i9milf5knm3lqjjnzwdvn0crjh9r5g-binutils-wrapper-2.46/bin/ar HOSTLD=/nix/store/b0i9milf5knm3lqjjnzwdvn0crjh9r5g-binutils-wrapper-2.46/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/jvim2hb9r8j2sskq5n5hn1xjnfryflsd-linux-7.1.6-dev/lib/modules/7.1.6/build KERNELRELEASE=7.1.6 BUILD_KERNEL_PATH=/nix/store/jvim2hb9r8j2sskq5n5hn1xjnfryflsd-linux-7.1.6-dev/lib/modules/7.1.6/build INSTALL_MOD_PATH=\$\(out\)/lib/modules/7.1.6
       > Compiling kernel module
       > make -C /nix/store/jvim2hb9r8j2sskq5n5hn1xjnfryflsd-linux-7.1.6-dev/lib/modules/7.1.6/build M=/build/source modules
       > make[1]: Entering directory '/nix/store/jvim2hb9r8j2sskq5n5hn1xjnfryflsd-linux-7.1.6-dev/lib/modules/7.1.6/build'
       > make[2]: Entering directory '/build/source'
       >   CC [M]  pn5xx_i2c.o
       > pn5xx_i2c.c:43:10: fatal error: linux/of_gpio.h: No such file or directory
       >    43 | #include <linux/of_gpio.h>
       >       |          ^~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/jvim2hb9r8j2sskq5n5hn1xjnfryflsd-linux-7.1.6-dev/lib/modules/7.1.6/source/scripts/Makefile.build:289: pn5xx_i2c.o] Error 1
       > make[3]: *** [/nix/store/jvim2hb9r8j2sskq5n5hn1xjnfryflsd-linux-7.1.6-dev/lib/modules/7.1.6/source/Makefile:2167: .] Error 2
       > make[2]: *** [/nix/store/jvim2hb9r8j2sskq5n5hn1xjnfryflsd-linux-7.1.6-dev/lib/modules/7.1.6/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/source'
       > make[1]: *** [/nix/store/jvim2hb9r8j2sskq5n5hn1xjnfryflsd-linux-7.1.6-dev/lib/modules/7.1.6/source/Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/jvim2hb9r8j2sskq5n5hn1xjnfryflsd-linux-7.1.6-dev/lib/modules/7.1.6/build'
       > make: *** [Makefile:13: pn5xx_i2c.ko] Error 2
       For full logs, run:
         nix log /nix/store/99916c719vyxlvn2dnxq4fz30g7nxa7j-nxp-pn5xx-0.4-unstable-2025-02-08-7.1.6.drv
error: Cannot build '/nix/store/2x7abn2h9rs9zqcp696yjky29pf51iqm-hwdb.bin.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qyaqhp0pcaqq4x4gp9ylmbfkjqrxwbk2-hwdb.bin
error: Cannot build '/nix/store/r6cyqljh33blb6b13i9155dbs2g72by7-linux-7.1.6-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/59sl7rcgp5ksklp59zfw0yalfcsplcyk-linux-7.1.6-modules
error: Cannot build '/nix/store/qmj34an0v0ajcrc4xsk3admhhf8x66jj-udev-rules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nvfiambz0nf9rql2qmblc0zfzff7bib3-udev-rules
error: Cannot build '/nix/store/cyicqcw58nfy2hzkm677pmb22l0alag5-nixos-system-arrakis-26.05.20260806.445d861.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b03x556iii9dgjn42fpp9n7j4zdi01ny-nixos-system-arrakis-26.05.20260806.445d861
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."arrakis".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
The module is simply enabled via
```
nfc-nci.enable = true;
```
and commenting out that line makes the build pass.

### Steps to reproduce

Enable the module with
```
nfc-nci.enable = true;
```
on 26.05 and `nixos-rebuild switch`

### Expected behaviour

It should keep building as it did before.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.05 (Yarara), 26.05.20260806.445d861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/63im7h5dmpwj0rjghrs7mi39vssm8hp8-source`
```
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
GitHub: https://github.com/NixOS/nixpkgs/issues/550459
