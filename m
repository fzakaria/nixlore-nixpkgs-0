From: "Vaider7" <Vaider7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llvmPackages.compiler-rt (x86_64-windows)
Date: Sat, 10 Jan 2026 07:33:11 +0000
Message-ID: <478659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478659
X-GitHub-Login: Vaider7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

With an up to date checkout of nixpkgs master branch:
```
nix build '.#pkgsCross.x86_64-windows.llvmPackages.compiler-rt'
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/dvfzddvc7c0w27lmkmc3hybc30kk5wq6-compiler-rt-x86_64-pc-windows-msvc-21.1.7.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7kiqccm6084lmbdd0p0nw78fj3hx6xgv-compiler-rt-x86_64-pc-windows-msvc-21.1.7
         /nix/store/r23b9p2ixxzf5l6ixdgfxfdrgy8hxgav-compiler-rt-x86_64-pc-windows-msvc-21.1.7-dev
       Last 25 log lines:
       >    11 | xf_float __floatdixf(int64_t a) { return (xf_float)a; }
       >       | ^
       > /build/compiler-rt-src-21.1.7/compiler-rt/lib/builtins/x86_64/floatdixf.c:11:43: error: use of undeclared identifier 'xf_float'
       >    11 | xf_float __floatdixf(int64_t a) { return (xf_float)a; }
       >       |                                           ^~~~~~~~
       > 2 errors generated.
       > [165/172] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/trunctfbf2.c.obj
       > [166/172] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/truncxfbf2.c.obj
       > [167/172] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/extendbfsf2.c.obj
       > [168/172] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/truncdfbf2.c.obj
       > [169/172] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/truncsfbf2.c.obj
       > [170/172] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/x86_64/chkstk.S.obj
       > [171/172] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/cpu_model/x86.c.obj
       > FAILED: [code=1] lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/cpu_model/x86.c.obj
       > /nix/store/wwc9f9rilwydzkmga0ki6l8pvv3i0g2r-x86_64-pc-windows-msvc-clang-wrapper-21.1.7/bin/x86_64-pc-windows-msvc-clang --target=x86_64-pc-windows-msvc -DVISIBILITY_HIDDEN -I/build/compiler-rt-src-21.1.7/compiler-rt/lib/builtins/../../../third-party/siphash/include -nodefaultlibs -Wall -Wno-unused-parameter -O3 -DNDEBUG -std=gnu11 -D_DLL -D_MT -Xclang --dependent-lib=msvcrt -fno-lto -Werror=array-bounds -Werror=uninitialized -Werror=shadow -Werror=empty-body -Werror=sizeof-pointer-memaccess -Werror=sizeof-array-argument -Werror=suspicious-memaccess -Werror=builtin-memcpy-chk-size -Werror=array-bounds-pointer-arithmetic -Werror=return-stack-address -Werror=sizeof-array-decay -Werror=format-insufficient-args -Wformat -nostdinc++ -fno-builtin -fvisibility=hidden -fomit-frame-pointer -DCOMPILER_RT_HAS_FLOAT16 -MD -MT lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/cpu_model/x86.c.obj -MF lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/cpu_model/x86.c.obj.d -o lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/cpu_model/x86.c.obj -c /build/compiler-rt-src-21.1.7/compiler-rt/lib/builtins/cpu_model/x86.c
       > In file included from /build/compiler-rt-src-21.1.7/compiler-rt/lib/builtins/cpu_model/x86.c:31:
       > In file included from /nix/store/wwc9f9rilwydzkmga0ki6l8pvv3i0g2r-x86_64-pc-windows-msvc-clang-wrapper-21.1.7/resource-root/include/intrin.h:22:
       > In file included from /nix/store/wwc9f9rilwydzkmga0ki6l8pvv3i0g2r-x86_64-pc-windows-msvc-clang-wrapper-21.1.7/resource-root/include/x86intrin.h:15:
       > In file included from /nix/store/wwc9f9rilwydzkmga0ki6l8pvv3i0g2r-x86_64-pc-windows-msvc-clang-wrapper-21.1.7/resource-root/include/immintrin.h:21:
       > In file included from /nix/store/wwc9f9rilwydzkmga0ki6l8pvv3i0g2r-x86_64-pc-windows-msvc-clang-wrapper-21.1.7/resource-root/include/xmmintrin.h:31:
       > /nix/store/wwc9f9rilwydzkmga0ki6l8pvv3i0g2r-x86_64-pc-windows-msvc-clang-wrapper-21.1.7/resource-root/include/mm_malloc.h:13:10: fatal error: 'stdlib.h' file not found
       >    13 | #include <stdlib.h>
       >       |          ^~~~~~~~~~
       > 1 error generated.
       > ninja: build stopped: subcommand failed.
```
### Additional context

Because of compiler-rt compilation error none of clang packages work targeting x86_64-windows

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20260102.fb7944c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478659
