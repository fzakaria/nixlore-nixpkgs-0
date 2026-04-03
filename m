From: "hpoussin" <hpoussin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: MinGW cross-compiler with useLLVM = true
Date: Fri, 03 Apr 2026 17:11:34 +0000
Message-ID: <506348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506348
X-GitHub-Login: hpoussin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce
Regression with commit f6f258efa101d493e9c8811de0d4d9e9d98af97f
`nix-shell -p buildPackages.clang --arg crossSystem '{ config = "i686-w64-mingw32"; libc = "msvcrt"; useLLVM = true; } -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/f6f258efa101d493e9c8811de0d4d9e9d98af97f.tar.gz`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
[109/175] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-i386.dir/atomic.c.obj
FAILED: [code=1] lib/builtins/CMakeFiles/clang_rt.builtins-i386.dir/atomic.c.obj 
/nix/store/6bymyjiv6h0a9hvjlwna4spqmc52m9l8-i686-w64-mingw32-clang-wrapper-21.1.8/bin/i686-w64-mingw32-clang --target=i686-w64-mingw32 -DVISIBILITY_HIDDEN -D_LIBATOMIC_USE_PTHREAD -I/build/compiler-rt-src-21.1.8/compiler-rt/lib/builtins/../../../third-party/siphash/include -Wall -Wno-unused-parameter -O3 -DNDEBUG -std=gnu11 -fno-lto -Werror=array-bounds -Werror=uninitialized -Werror=shadow -Werror=empty-body -Werror=sizeof-pointer-memaccess -Werror=sizeof-array-argument -Werror=suspicious-memaccess -Werror=builtin-memcpy-chk-size -Werror=array-bounds-pointer-arithmetic -Werror=return-stack-address -Werror=sizeof-array-decay -Werror=format-insufficient-args -Wformat -nostdinc++ -fPIC -fno-builtin -fvisibility=hidden -fomit-frame-pointer -DCOMPILER_RT_HAS_FLOAT16 -MD -MT lib/builtins/CMakeFiles/clang_rt.builtins-i386.dir/atomic.c.obj -MF lib/builtins/CMakeFiles/clang_rt.builtins-i386.dir/atomic.c.obj.d -o lib/builtins/CMakeFiles/clang_rt.builtins-i386.dir/atomic.c.obj -c /build/compiler-rt-src-21.1.8/compiler-rt/lib/builtins/atomic.c
/build/compiler-rt-src-21.1.8/compiler-rt/lib/builtins/atomic.c:60:10: fatal error: 'pthread.h' file not found
   60 | #include <pthread.h>
      |          ^~~~~~~~~~~
1 error generated.
```
### Additional context

Previous commit 9e1788a6455a3c5ee0656fc78b7b75ed988c678d works.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.78, NixOS, 25.11 (Xantusia), 25.11.8478.bcd464ccd2a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/lvqz0l3snljd65r7xhq0j3xihvj7lqn3-nixos-25.11/nixos`

### Notify maintainers
@mildsunrise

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
GitHub: https://github.com/NixOS/nixpkgs/issues/506348
