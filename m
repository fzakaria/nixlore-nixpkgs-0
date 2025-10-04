From: "crims0nHD" <crims0nHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tbb_2022: Failing to build for armv7l due to faulty compile flag
Date: Sat, 04 Oct 2025 22:03:43 +0000
Message-ID: <448652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448652
X-GitHub-Login: crims0nHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Building linux-next failes due to a compile flag being enabled in the CMakeLists.txt for armv7l.

This issue was patched in commit 65d46656f56200a7e89168824c4dbe4943421ff9 upstream on July the 2nd, but is not part of any major version release.

I would advise creating a local patch until upstream releases a new version.

### Steps to reproduce

Build linux 6.17.0-next-20251003 with armv7l-unknown-linux-gnueabihf as the hostPlatform and building /nix/store/jf3iidqgyqg7a4rfs4m2i3pghkw62vxx-tbb-armv7l-unknown-linux-gnueabihf-2022.2.0.drv will fail.

I have the current setup documented on my repo at [de1-soc-nixos](https://github.com/crims0nHD/de1-soc-nixos) on the linux-next branch.

I am running the command `nix build .#sdImage` to build the entire project on a x86-64 Linux machine.

### Expected behaviour

The -fcf-protection=full flag should not be passed to the compiler.

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/jf3iidqgyqg7a4rfs4m2i3pghkw62vxx-tbb-armv7l-unknown-linux-gnueabihf-2022.2.0.drv' failed with exit code 1;
       last 25 log lines:
       > FAILED: [code=1] src/tbb/CMakeFiles/tbb.dir/allocator.cpp.o
       > /nix/store/cpabiq108pbn5236mmhiz67vbk6yss10-armv7l-unknown-linux-gnueabihf-gcc-wrapper-14.3.0/bin/armv7l-unknown-linux-gnueabihf-g++ -D__TBB_BUILD -D__TBB_SKIP_DEPENDENCY_SIGNATURE_VERIFICATION=1 -D__TBB_USE_ITT_NOTIFY -I/build/source/src/tbb/../../include -O3 -DNDEBUG -std=c++11 -flto=auto -fno-fat-lto-objects -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -flifetime-dse=1 -Wall -Wextra -Werror -Wfatal-errors -fcf-protection=full -fstack-clash-protection -D__TBB_GNU_ASM_VERSION=2044 -fno-strict-overflow -fno-delete-null-pointer-checks -fwrapv -Wformat -Wformat-security -Werror=format-security -fstack-protector-strong -D_FORTIFY_SOURCE=2 -ffile-prefix-map=/build/source/= -ffile-prefix-map=..//= -MD -MT src/tbb/CMakeFiles/tbb.dir/allocator.cpp.o -MF src/tbb/CMakeFiles/tbb.dir/allocator.cpp.o.d -o src/tbb/CMakeFiles/tbb.dir/allocator.cpp.o -c /build/source/src/tbb/allocator.cpp
       > cc1plus: error: '-fcf-protection=full' is not supported for this target
       > compilation terminated due to -Wfatal-errors.
       > [9/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/arena_slot.cpp.o
       > FAILED: [code=1] src/tbb/CMakeFiles/tbb.dir/arena_slot.cpp.o
       > /nix/store/cpabiq108pbn5236mmhiz67vbk6yss10-armv7l-unknown-linux-gnueabihf-gcc-wrapper-14.3.0/bin/armv7l-unknown-linux-gnueabihf-g++ -D__TBB_BUILD -D__TBB_SKIP_DEPENDENCY_SIGNATURE_VERIFICATION=1 -D__TBB_USE_ITT_NOTIFY -I/build/source/src/tbb/../../include -O3 -DNDEBUG -std=c++11 -flto=auto -fno-fat-lto-objects -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -flifetime-dse=1 -Wall -Wextra -Werror -Wfatal-errors -fcf-protection=full -fstack-clash-protection -D__TBB_GNU_ASM_VERSION=2044 -fno-strict-overflow -fno-delete-null-pointer-checks -fwrapv -Wformat -Wformat-security -Werror=format-security -fstack-protector-strong -D_FORTIFY_SOURCE=2 -ffile-prefix-map=/build/source/= -ffile-prefix-map=..//= -MD -MT src/tbb/CMakeFiles/tbb.dir/arena_slot.cpp.o -MF src/tbb/CMakeFiles/tbb.dir/arena_slot.cpp.o.d -o src/tbb/CMakeFiles/tbb.dir/arena_slot.cpp.o -c /build/source/src/tbb/arena_slot.cpp
       > cc1plus: error: '-fcf-protection=full' is not supported for this target
       > compilation terminated due to -Wfatal-errors.
       > [10/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/arena.cpp.o
       > FAILED: [code=1] src/tbb/CMakeFiles/tbb.dir/arena.cpp.o
       > /nix/store/cpabiq108pbn5236mmhiz67vbk6yss10-armv7l-unknown-linux-gnueabihf-gcc-wrapper-14.3.0/bin/armv7l-unknown-linux-gnueabihf-g++ -D__TBB_BUILD -D__TBB_SKIP_DEPENDENCY_SIGNATURE_VERIFICATION=1 -D__TBB_USE_ITT_NOTIFY -I/build/source/src/tbb/../../include -O3 -DNDEBUG -std=c++11 -flto=auto -fno-fat-lto-objects -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -flifetime-dse=1 -Wall -Wextra -Werror -Wfatal-errors -fcf-protection=full -fstack-clash-protection -D__TBB_GNU_ASM_VERSION=2044 -fno-strict-overflow -fno-delete-null-pointer-checks -fwrapv -Wformat -Wformat-security -Werror=format-security -fstack-protector-strong -D_FORTIFY_SOURCE=2 -ffile-prefix-map=/build/source/= -ffile-prefix-map=..//= -MD -MT src/tbb/CMakeFiles/tbb.dir/arena.cpp.o -MF src/tbb/CMakeFiles/tbb.dir/arena.cpp.o.d -o src/tbb/CMakeFiles/tbb.dir/arena.cpp.o -c /build/source/src/tbb/arena.cpp
       > cc1plus: error: '-fcf-protection=full' is not supported for this target
       > compilation terminated due to -Wfatal-errors.
       > [11/332] Building CXX object src/tbbmalloc_proxy/CMakeFiles/tbbmalloc_proxy.dir/proxy.cpp.o
       > FAILED: [code=1] src/tbbmalloc_proxy/CMakeFiles/tbbmalloc_proxy.dir/proxy.cpp.o
       > /nix/store/cpabiq108pbn5236mmhiz67vbk6yss10-armv7l-unknown-linux-gnueabihf-gcc-wrapper-14.3.0/bin/armv7l-unknown-linux-gnueabihf-g++ -D__TBBMALLOCPROXY_BUILD -I/build/source/src/tbbmalloc_proxy/../../include -I/build/source/src/tbbmalloc/../../include -O3 -DNDEBUG -std=c++11 -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -flifetime-dse=1 -Wall -Wextra -Werror -Wfatal-errors -Wno-sized-deallocation -fcf-protection=full -fstack-clash-protection -D__TBB_GNU_ASM_VERSION=2044 -fno-strict-overflow -fno-delete-null-pointer-checks -fwrapv -Wformat -Wformat-security -Werror=format-security -fstack-protector-strong -D_FORTIFY_SOURCE=2 -ffile-prefix-map=/build/source/= -ffile-prefix-map=..//= -MD -MT src/tbbmalloc_proxy/CMakeFiles/tbbmalloc_proxy.dir/proxy.cpp.o -MF src/tbbmalloc_proxy/CMakeFiles/tbbmalloc_proxy.dir/proxy.cpp.o.d -o src/tbbmalloc_proxy/CMakeFiles/tbbmalloc_proxy.dir/proxy.cpp.o -c /build/source/src/tbbmalloc_proxy/proxy.cpp
       > cc1plus: error: '-fcf-protection=full' is not supported for this target
       > compilation terminated due to -Wfatal-errors.
       > [12/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/address_waiter.cpp.o
       > FAILED: [code=1] src/tbb/CMakeFiles/tbb.dir/address_waiter.cpp.o
       > /nix/store/cpabiq108pbn5236mmhiz67vbk6yss10-armv7l-unknown-linux-gnueabihf-gcc-wrapper-14.3.0/bin/armv7l-unknown-linux-gnueabihf-g++ -D__TBB_BUILD -D__TBB_SKIP_DEPENDENCY_SIGNATURE_VERIFICATION=1 -D__TBB_USE_ITT_NOTIFY -I/build/source/src/tbb/../../include -O3 -DNDEBUG -std=c++11 -flto=auto -fno-fat-lto-objects -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -flifetime-dse=1 -Wall -Wextra -Werror -Wfatal-errors -fcf-protection=full -fstack-clash-protection -D__TBB_GNU_ASM_VERSION=2044 -fno-strict-overflow -fno-delete-null-pointer-checks -fwrapv -Wformat -Wformat-security -Werror=format-security -fstack-protector-strong -D_FORTIFY_SOURCE=2 -ffile-prefix-map=/build/source/= -ffile-prefix-map=..//= -MD -MT src/tbb/CMakeFiles/tbb.dir/address_waiter.cpp.o -MF src/tbb/CMakeFiles/tbb.dir/address_waiter.cpp.o.d -o src/tbb/CMakeFiles/tbb.dir/address_waiter.cpp.o -c /build/source/src/tbb/address_waiter.cpp
       > cc1plus: error: '-fcf-protection=full' is not supported for this target
       > compilation terminated due to -Wfatal-errors.
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/jf3iidqgyqg7a4rfs4m2i3pghkw62vxx-tbb-armv7l-unknown-linux-gnueabihf-2022.2.0.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.94, NixOS, 24.11 (Vicuna), 24.11.719113.50ab793786d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

silvanshade
thoughtpolice
tmarkus

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448652
