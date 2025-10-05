From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.riscv64.tbb
Date: Sun, 05 Oct 2025 01:40:08 +0000
Message-ID: <448711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448711
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Use the example SD card image on the NixOS wiki
https://wiki.nixos.org/wiki/NixOS_on_RISCV/VisionFive_2
2. Update the inputs to unstable
2. Try to build it

I also enabled the ssh daemon and set hashedPassword

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
tbb> cc1plus: error: '-fcf-protection=full' is not supported for this target
tbb> compilation terminated due to -Wfatal-errors.
tbb> ninja: build stopped: subcommand failed.
tdb> Checking for libtirpc headers                            : not found
error: builder for '/nix/store/sx7kcqvgnvpg8ics4yl9x3sfb6iscaip-tbb-riscv64-unknown-linux-gnu-2022.2.0.drv' failed with exit code 1;
       last 25 log lines:
       > FAILED: [code=1] src/tbb/CMakeFiles/tbb.dir/arena_slot.cpp.o
       > /nix/store/2hb2iha41g11y92c5w9yr7q5cp6hmyyv-riscv64-unknown-linux-gnu-gcc-wrapper-14.3.0/bin/riscv64-unknown-linux-gnu-g++ -D__TBB_BUILD -D__TBB_SKIP_DEPENDENCY_SIGNATURE_VERIFICATION=1 -I/build/source/src/tbb/../../include -O3 -DNDEBUG -std=c++11 -flto=auto -fno-fat-lto-objects -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -flifetime-dse=1 -Wall -Wextra -Werror -Wfatal-errors -fcf-protection=full -fstack-clash-protection -D__TBB_GNU_ASM_VERSION=2044 -fno-strict-overflow -fno-delete-null-pointer-checks -fwrapv -Wformat -Wformat-security -Werror=format-security -fstack-protector-strong -D_FORTIFY_SOURCE=2 -ffile-prefix-map=/build/source/= -ffile-prefix-map=..//= -MD -MT src/tbb/CMakeFiles/tbb.dir/arena_slot.cpp.o -MF src/tbb/CMakeFiles/tbb.dir/arena_slot.cpp.o.d -o src/tbb/CMakeFiles/tbb.dir/arena_slot.cpp.o -c /build/source/src/tbb/arena_slot.cpp
       > cc1plus: error: '-fcf-protection=full' is not supported for this target
       > compilation terminated due to -Wfatal-errors.
       > [13/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/exception.cpp.o
       > FAILED: [code=1] src/tbb/CMakeFiles/tbb.dir/exception.cpp.o
       > /nix/store/2hb2iha41g11y92c5w9yr7q5cp6hmyyv-riscv64-unknown-linux-gnu-gcc-wrapper-14.3.0/bin/riscv64-unknown-linux-gnu-g++ -D__TBB_BUILD -D__TBB_SKIP_DEPENDENCY_SIGNATURE_VERIFICATION=1 -I/build/source/src/tbb/../../include -O3 -DNDEBUG -std=c++11 -flto=auto -fno-fat-lto-objects -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -flifetime-dse=1 -Wall -Wextra -Werror -Wfatal-errors -fcf-protection=full -fstack-clash-protection -D__TBB_GNU_ASM_VERSION=2044 -fno-strict-overflow -fno-delete-null-pointer-checks -fwrapv -Wformat -Wformat-security -Werror=format-security -fstack-protector-strong -D_FORTIFY_SOURCE=2 -ffile-prefix-map=/build/source/= -ffile-prefix-map=..//= -MD -MT src/tbb/CMakeFiles/tbb.dir/exception.cpp.o -MF src/tbb/CMakeFiles/tbb.dir/exception.cpp.o.d -o src/tbb/CMakeFiles/tbb.dir/exception.cpp.o -c /build/source/src/tbb/exception.cpp
       > cc1plus: error: '-fcf-protection=full' is not supported for this target
       > compilation terminated due to -Wfatal-errors.
       > [14/332] Building CXX object src/tbbmalloc_proxy/CMakeFiles/tbbmalloc_proxy.dir/proxy.cpp.o
       > FAILED: [code=1] src/tbbmalloc_proxy/CMakeFiles/tbbmalloc_proxy.dir/proxy.cpp.o
       > /nix/store/2hb2iha41g11y92c5w9yr7q5cp6hmyyv-riscv64-unknown-linux-gnu-gcc-wrapper-14.3.0/bin/riscv64-unknown-linux-gnu-g++ -D__TBBMALLOCPROXY_BUILD -I/build/source/src/tbbmalloc_proxy/../../include -I/build/source/src/tbbmalloc/../../include -O3 -DNDEBUG -std=c++11 -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -flifetime-dse=1 -Wall -Wextra -Werror -Wfatal-errors -Wno-sized-deallocation -fcf-protection=full -fstack-clash-protection -D__TBB_GNU_ASM_VERSION=2044 -fno-strict-overflow -fno-delete-null-pointer-checks -fwrapv -Wformat -Wformat-security -Werror=format-security -fstack-protector-strong -D_FORTIFY_SOURCE=2 -ffile-prefix-map=/build/source/= -ffile-prefix-map=..//= -MD -MT src/tbbmalloc_proxy/CMakeFiles/tbbmalloc_proxy.dir/proxy.cpp.o -MF src/tbbmalloc_proxy/CMakeFiles/tbbmalloc_proxy.dir/proxy.cpp.o.d -o src/tbbmalloc_proxy/CMakeFiles/tbbmalloc_proxy.dir/proxy.cpp.o -c /build/source/src/tbbmalloc_proxy/proxy.cpp
       > cc1plus: error: '-fcf-protection=full' is not supported for this target
       > compilation terminated due to -Wfatal-errors.
       > [15/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/address_waiter.cpp.o
       > FAILED: [code=1] src/tbb/CMakeFiles/tbb.dir/address_waiter.cpp.o
       > /nix/store/2hb2iha41g11y92c5w9yr7q5cp6hmyyv-riscv64-unknown-linux-gnu-gcc-wrapper-14.3.0/bin/riscv64-unknown-linux-gnu-g++ -D__TBB_BUILD -D__TBB_SKIP_DEPENDENCY_SIGNATURE_VERIFICATION=1 -I/build/source/src/tbb/../../include -O3 -DNDEBUG -std=c++11 -flto=auto -fno-fat-lto-objects -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -flifetime-dse=1 -Wall -Wextra -Werror -Wfatal-errors -fcf-protection=full -fstack-clash-protection -D__TBB_GNU_ASM_VERSION=2044 -fno-strict-overflow -fno-delete-null-pointer-checks -fwrapv -Wformat -Wformat-security -Werror=format-security -fstack-protector-strong -D_FORTIFY_SOURCE=2 -ffile-prefix-map=/build/source/= -ffile-prefix-map=..//= -MD -MT src/tbb/CMakeFiles/tbb.dir/address_waiter.cpp.o -MF src/tbb/CMakeFiles/tbb.dir/address_waiter.cpp.o.d -o src/tbb/CMakeFiles/tbb.dir/address_waiter.cpp.o -c /build/source/src/tbb/address_waiter.cpp
       > cc1plus: error: '-fcf-protection=full' is not supported for this target
       > compilation terminated due to -Wfatal-errors.
       > [16/332] Building CXX object src/tbbmalloc/CMakeFiles/tbbmalloc.dir/large_objects.cpp.o
       > FAILED: [code=1] src/tbbmalloc/CMakeFiles/tbbmalloc.dir/large_objects.cpp.o
       > /nix/store/2hb2iha41g11y92c5w9yr7q5cp6hmyyv-riscv64-unknown-linux-gnu-gcc-wrapper-14.3.0/bin/riscv64-unknown-linux-gnu-g++ -D__TBBMALLOC_BUILD -I/build/source/src/tbbmalloc/../../include -O3 -DNDEBUG -std=c++11 -flto=auto -fno-fat-lto-objects -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -flifetime-dse=1 -Wall -Wextra -Werror -Wfatal-errors -fcf-protection=full -fstack-clash-protection -fno-rtti -fno-exceptions -D__TBB_GNU_ASM_VERSION=2044 -fno-strict-overflow -fno-delete-null-pointer-checks -fwrapv -Wformat -Wformat-security -Werror=format-security -fstack-protector-strong -D_FORTIFY_SOURCE=2 -ffile-prefix-map=/build/source/= -ffile-prefix-map=..//= -MD -MT src/tbbmalloc/CMakeFiles/tbbmalloc.dir/large_objects.cpp.o -MF src/tbbmalloc/CMakeFiles/tbbmalloc.dir/large_objects.cpp.o.d -o src/tbbmalloc/CMakeFiles/tbbmalloc.dir/large_objects.cpp.o -c /build/source/src/tbbmalloc/large_objects.cpp
       > cc1plus: error: '-fcf-protection=full' is not supported for this target
       > compilation terminated due to -Wfatal-errors.
       > ninja: build stopped: subcommand failed.
       For full logs, run:
       	nix log /nix/store/sx7kcqvgnvpg8ics4yl9x3sfb6iscaip-tbb-riscv64-unknown-linux-gnu-2022.2.0.drv
```

### Additional context

```
Inputs:
├───nixos-hardware: github:nixos/nixos-hardware/3441b5242af7577230a78ffb03542add264179ab
│   Last modified: 2025-10-04 08:58:59
└───nixpkgs: github:nixos/nixpkgs/7df7ff7d8e00218376575f0acdcc5d66741351ee
    Last modified: 2025-10-02 00:57:58
```

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20250914.c23193b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250913-8981fb5
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/rsmyth/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/rsmyth/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/rsmyth/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/rsmyth/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/7i3717xygimafs7i23vcc09zcwjylhb0-lix-2.94.0-dev-pre20250913-8981fb5/share`
 - nixpkgs: `/nix/store/x3zxarhzf3iimqc9n2q5md2wdp3jqxhc-source`

### Notify maintainers


@NixOS/risc-v 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/448711
