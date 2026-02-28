From: "TroyKomodo" <TroyKomodo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages_22: CompilerRT-nolibc requires sys/auxv.h on linux_aarch64
Date: Sat, 28 Feb 2026 10:34:39 +0000
Message-ID: <495155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495155
X-GitHub-Login: TroyKomodo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

compiler-rt without libs needs a header from glibc.

### Steps to reproduce

use `pkgs.llvmPackages_22`

### Expected behaviour

For this package to work

### Screenshots

_No response_

### Relevant log output
```console
troy@troy-thinkpad ~/g/p/v10-sdk-working (troy/ci-gcsfuse)> nix develop .
warning: Git tree '/home/troy/github/paravision/v10-sdk-working' is dirty
error: Cannot build '/nix/store/zb1fn8qrpnhnl13pbwmvq1yx8z8zcz9g-compiler-rt-22.1.0-rc3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8xdi6gh6xzsy5z1n3j562ln2ii1jmga5-compiler-rt-22.1.0-rc3-dev
         /nix/store/p53fqra2nqyxshjrj8gny7ynxm0zj21k-compiler-rt-22.1.0-rc3
       Last 25 log lines:
       > [265/402] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/udivdi3.c.o
       > [266/402] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/udivti3.c.o
       > [267/402] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/udivsi3.c.o
       > [268/402] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/udivmoddi4.c.o
       > [269/402] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/umodsi3.c.o
       > [270/402] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/umoddi3.c.o
       > [271/402] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/cpu_model/aarch64.c.o
       > FAILED: [code=1] lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/cpu_model/aarch64.c.o
       > /nix/store/gdv10mjbq4ish5di4lh83c02qqwmr4s1-clang-wrapper-22.1.0-rc3/bin/clang --target=aarch64-unknown-linux-gnu -DDISABLE_AARCH64_FMV -DHAS_ASM_LSE -DVISIBILITY_HIDDEN -D__func__=__FUNCTION__ -I/build/compiler-rt-src-22.1.0-rc3/compiler-rt/lib/builtins/../../../third-party/siphash/include -nodefaultlibs -O3 -DNDEBUG -std=gnu11 -Wno-c2y-extensions -fvisibility=hidden -MD -MT lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/cpu_model/aarch64.c.o -MF lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/cpu_model/aarch64.c.o.d -o lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/cpu_model/aarch64.c.o -c /build/compiler-rt-src-22.1.0-rc3/compiler-rt/lib/builtins/cpu_model/aarch64.c
       > /build/compiler-rt-src-22.1.0-rc3/compiler-rt/lib/builtins/cpu_model/aarch64.c:51:10: fatal error: 'sys/auxv.h' file not found
       >    51 | #include <sys/auxv.h>
       >       |          ^~~~~~~~~~~~
       > 1 error generated.
       > [272/402] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/umodti3.c.o
       > [273/402] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/clear_cache.c.o
       > [274/402] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/udivmodti4.c.o
       > [275/402] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/aarch64/fp_mode.c.o
       > [276/402] Building CXX object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/aarch64/emupac.cpp.o
       > [277/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas1_1.S.o
       > [278/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas1_2.S.o
       > [279/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas1_3.S.o
       > [280/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas1_4.S.o
       > [281/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas1_5.S.o
       > [282/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas2_1.S.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/zb1fn8qrpnhnl13pbwmvq1yx8z8zcz9g-compiler-rt-22.1.0-rc3.drv
error: Cannot build '/nix/store/jh4ggkgc5jnsrmjwvm8zqmg6sn0zi5pb-clang-wrapper-22.1.0-rc3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3ax174rc2mmip3q7c0jssx56nl4kz5ch-clang-wrapper-22.1.0-rc3
error: Cannot build '/nix/store/46dszshkvfcd18rivcx4chl7dhbppk0n-stdenv-linux.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mbav64rx03nrr59v5xci9k6yk4ip4yf4-stdenv-linux
error: Cannot build '/nix/store/s85ijqjz6xs2vhz6a4klx9265sq51p8c-libunwind-22.1.0-rc3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/57zn3cpdmr0j6hq7j5r1v0s8bhzragcp-libunwind-22.1.0-rc3
         /nix/store/i7im74l8f0wma98wyi4ha8b54g60ppsm-libunwind-22.1.0-rc3-dev
```
### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.19.0, NixOS, 25.11 (Xantusia), 25.11.20260220.c217913`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/59c65vmrl55gcgqaam9pxrcvqkrgvd9g-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495155
