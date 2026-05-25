From: "m4r1vs" <m4r1vs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openrazer
Date: Mon, 25 May 2026 11:41:38 +0000
Message-ID: <523973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523973
X-GitHub-Login: m4r1vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

`hardware.openrazer.enable = true` and `boot.kernelPackages = pkgs.linuxPackages_zen`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/330337264

### Relevant log output

```console
Using udevCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/5vn0qgyw7hdd7l8zbms4wgw4gvlbbzi8-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16 SHELL=/nix/store/3hgg7pr65imdrifqqh3flg3arvkc2r22-bash-5.3p3/bin/bash CC=/nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/bin/gcc LD=/nix/store/i7mdvmliqcb5lz0nqija8rq55vws6gi8-binutils-2.44/bin/ld AR=/nix/store/8v97ngkcpfzgghwnnr7fsz33p2x22gy9-gcc-wrapper-14.3.0/bin/ar NM=/nix/store/8v97ngkcpfzgghwnnr7fsz33p2x22gy9-gcc-wrapper-14.3.0/bin/nm STRIP=/nix/store/i7mdvmliqcb5lz0nqija8rq55vws6gi8-binutils-2.44/bin/strip OBJCOPY=/nix/store/8v97ngkcpfzgghwnnr7fsz33p2x22gy9-gcc-wrapper-14.3.0/bin/objcopy OBJDUMP=/nix/store/8v97ngkcpfzgghwnnr7fsz33p2x22gy9-gcc-wrapper-14.3.0/bin/objdump READELF=/nix/store/8v97ngkcpfzgghwnnr7fsz33p2x22gy9-gcc-wrapper-14.3.0/bin/readelf HOSTCC=/nix/store/8v97ngkcpfzgghwnnr7fsz33p2x22gy9-gcc-wrapper-14.3.0/bin/cc HOSTCXX=/nix/store/8v97ngkcpfzgghwnnr7fsz33p2x22gy9-gcc-wrapper-14.3.0/bin/c++ HOSTAR=/nix/store/iz5lckcsg66r223si2gck7csk2hihj0m-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/iz5lckcsg66r223si2gck7csk2hihj0m-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/p5wlrgmxzwsmnnjxbrylv7qa72p1zsyq-linux-zen-7.0.9-dev/lib/modules/7.0.9-zen1/build KERNELDIR=/nix/store/p5wlrgmxzwsmnnjxbrylv7qa72p1zsyq-linux-zen-7.0.9-dev/lib/modules/7.0.9-zen1/build

:: Compiling OpenRazer kernel modules
========================================
make -C /nix/store/p5wlrgmxzwsmnnjxbrylv7qa72p1zsyq-linux-zen-7.0.9-dev/lib/modules/7.0.9-zen1/build M=/build/source/driver modules
make[1]: Entering directory '/nix/store/p5wlrgmxzwsmnnjxbrylv7qa72p1zsyq-linux-zen-7.0.9-dev/lib/modules/7.0.9-zen1/build'
make[2]: Entering directory '/build/source/driver'
  CC [M]  razerkbd_driver.o
  CC [M]  razercommon.o
  CC [M]  razerchromacommon.o
  CC [M]  razermouse_driver.o
  CC [M]  razerkraken_driver.o
  CC [M]  razeraccessory_driver.o
razerkbd_driver.c: In function 'razer_raw_event_bitfield':
razerkbd_driver.c:3750:29: error: too few arguments to function 'hid_report_raw_event'
 3750 |                             hid_report_raw_event(hdev, HID_INPUT_REPORT, xdata, sizeof(xdata), 0);
      |                             ^~~~~~~~~~~~~~~~~~~~
In file included from razerkbd_driver.c:11:
/nix/store/p5wlrgmxzwsmnnjxbrylv7qa72p1zsyq-linux-zen-7.0.9-dev/lib/modules/7.0.9-zen1/source/include/linux/hid.h:1271:5: note: declared here
 1271 | int hid_report_raw_event(struct hid_device *hid, enum hid_report_type type, u8 *data,
      |     ^~~~~~~~~~~~~~~~~~~~
razerkbd_driver.c:3754:29: error: too few arguments to function 'hid_report_raw_event'
 3754 |                             hid_report_raw_event(hdev, HID_INPUT_REPORT, xdata, sizeof(xdata), 0);
      |                             ^~~~~~~~~~~~~~~~~~~~
/nix/store/p5wlrgmxzwsmnnjxbrylv7qa72p1zsyq-linux-zen-7.0.9-dev/lib/modules/7.0.9-zen1/source/include/linux/hid.h:1271:5: note: declared here
 1271 | int hid_report_raw_event(struct hid_device *hid, enum hid_report_type type, u8 *data,
      |     ^~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/p5wlrgmxzwsmnnjxbrylv7qa72p1zsyq-linux-zen-7.0.9-dev/lib/modules/7.0.9-zen1/source/scripts/Makefile.build:289: razerkbd_driver.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/p5wlrgmxzwsmnnjxbrylv7qa72p1zsyq-linux-zen-7.0.9-dev/lib/modules/7.0.9-zen1/source/Makefile:2106: .] Error 2
make[2]: *** [/nix/store/p5wlrgmxzwsmnnjxbrylv7qa72p1zsyq-linux-zen-7.0.9-dev/lib/modules/7.0.9-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/source/driver'
make[1]: *** [/nix/store/p5wlrgmxzwsmnnjxbrylv7qa72p1zsyq-linux-zen-7.0.9-dev/lib/modules/7.0.9-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/p5wlrgmxzwsmnnjxbrylv7qa72p1zsyq-linux-zen-7.0.9-dev/lib/modules/7.0.9-zen1/build'
make: *** [Makefile:38: driver] Error 2
```

### Additional context

Builds fine with the regular linux kernel.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.6-zen1, NixOS, 25.11 (Xantusia), 25.11.20260514.d7a713c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - nixpkgs: `/nix/store/jf7h05118kz9qrf7ny5mhln8myf2plz1-source`


### Notify maintainers

@evanjs 
@roelvandijk 
@Lucus16 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/523973
