From: "zivarah" <zivarah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [staging-next] Build failure: dfu-programmer
Date: Sun, 21 Dec 2025 06:07:46 +0000
Message-ID: <472891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472891
X-GitHub-Login: zivarah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Reproduced against `staging-next` on 292c59500502 (Merge master into staging-next, 2025-12-21)

- `nix-build -A dfu-programmer`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/316548917

### Relevant log output

```console
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this derivation will be built:
  /nix/store/j7sw3w0ay9vf75wczl1yc0m609mpyrp7-dfu-programmer-0.7.2.drv
building '/nix/store/j7sw3w0ay9vf75wczl1yc0m609mpyrp7-dfu-programmer-0.7.2.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/gpnqf2cxka92skd5vdm0n5rv3fnwkb1w-dfu-programmer-0.7.2.tar.gz
source root is dfu-programmer-0.7.2
setting SOURCE_DATE_EPOCH to timestamp 1423091181 of file "dfu-programmer-0.7.2/fedora/dfu-programmer.spec"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
configure flags: --disable-dependency-tracking --prefix=/nix/store/rn6c8gfsm0s59nkg87z5s185f3ilkmlw-dfu-programmer-0.7.2 --disable-libusb_1_0
checking for a BSD-compatible install... /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking for style of include used by make... GNU
checking dependency style of gcc... none
using libusb
checking how to run the C preprocessor... gcc -E
checking for grep that handles long lines and -e... /nix/store/qfmq7p42ak5yn389qvx7zpxkan5i4xiy-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/qfmq7p42ak5yn389qvx7zpxkan5i4xiy-gnugrep-3.12/bin/grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking usb.h usability... yes
checking usb.h presence... yes
checking for usb.h... yes
checking for usb_interrupt_read in -lusb... yes
checking for ANSI C header files... (cached) yes
checking for an ANSI C-conforming const... yes
checking for size_t... yes
checking for stdlib.h... (cached) yes
checking for GNU libc compatible malloc... yes
checking for working memcmp... yes
configure: creating ./config.status
config.status: creating fedora/dfu-programmer.spec
config.status: creating Makefile
config.status: creating docs/Makefile
config.status: creating src/Makefile
config.status: creating src/config.h
config.status: executing depfiles commands
Running phase: buildPhase
build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
Making all in src
make[1]: Entering directory '/build/dfu-programmer-0.7.2/src'
make  all-am
make[2]: Entering directory '/build/dfu-programmer-0.7.2/src'
gcc -DHAVE_CONFIG_H -I.    -Wall -g -O2 -c main.c
In file included from dfu.h:35,
                 from main.c:34:
dfu-bool.h:5:5: error: cannot use keyword 'false' as enumeration constant
    5 |     false = 0,
      |     ^~~~~
dfu-bool.h:5:5: note: 'false' is a keyword with '-std=c23' onwards
make[2]: *** [Makefile:276: main.o] Error 1
make[2]: Leaving directory '/build/dfu-programmer-0.7.2/src'
make[1]: *** [Makefile:165: all] Error 2
make[1]: Leaving directory '/build/dfu-programmer-0.7.2/src'
make: *** [Makefile:245: all-recursive] Error 1
error: Cannot build '/nix/store/j7sw3w0ay9vf75wczl1yc0m609mpyrp7-dfu-programmer-0.7.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/rn6c8gfsm0s59nkg87z5s185f3ilkmlw-dfu-programmer-0.7.2
       Last 25 log lines:
       > configure: creating ./config.status
       > config.status: creating fedora/dfu-programmer.spec
       > config.status: creating Makefile
       > config.status: creating docs/Makefile
       > config.status: creating src/Makefile
       > config.status: creating src/config.h
       > config.status: executing depfiles commands
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
       > Making all in src
       > make[1]: Entering directory '/build/dfu-programmer-0.7.2/src'
       > make  all-am
       > make[2]: Entering directory '/build/dfu-programmer-0.7.2/src'
       > gcc -DHAVE_CONFIG_H -I.    -Wall -g -O2 -c main.c
       > In file included from dfu.h:35,
       >                  from main.c:34:
       > dfu-bool.h:5:5: error: cannot use keyword 'false' as enumeration constant
       >     5 |     false = 0,
       >       |     ^~~~~
       > dfu-bool.h:5:5: note: 'false' is a keyword with '-std=c23' onwards
       > make[2]: *** [Makefile:276: main.o] Error 1
       > make[2]: Leaving directory '/build/dfu-programmer-0.7.2/src'
       > make[1]: *** [Makefile:165: all] Error 2
       > make[1]: Leaving directory '/build/dfu-programmer-0.7.2/src'
       > make: *** [Makefile:245: all-recursive] Error 1
       For full logs, run:
         nix log /nix/store/j7sw3w0ay9vf75wczl1yc0m609mpyrp7-dfu-programmer-0.7.2.drv
```

### Additional context

It looks like nixpkgs is using a pretty old version of `dfu-programmer` (0.7.2), while upstream is at 1.1.0. Notably, the line of code failing to build does not appear to be present in 1.1.0.

The repository has moved from sourceforge to GitHub since the last version update here in nixpkgs. It also no longer supports `libusb0`, instead using `libusb1` (or so I've gathered from the release notes). Note that I am not a maintainer of `dfu-programmer` nor even a little familiar with it, I am just seeing this failure because my system has `qmk` which relies on `dfu-programmer`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 26.05 (Yarara), 26.05.20251211.2fbfb1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/3x4zykgw2993df9a4l3dqcl7la79f4hf-source`

### Notify maintainers

@the-kenny (not listed as the maintainer but you appear to be the owner of the email under which this package was added and updated in the past). 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472891
