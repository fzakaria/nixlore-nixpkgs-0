From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?pkgsCross.ucrtAarch64:_compiler-rt_(aarch64-w64-mingw32)_fails_?= =?utf-8?q?=E2=80=94_atomic.c_can't_find_pthread.h_(standalone_libatomic_f?= =?utf-8?q?orces_=5FLIBATOMIC=5FUSE=5FPTHREAD)?=
Date: Mon, 22 Jun 2026 12:26:55 +0000
Message-ID: <534236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534236
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building anything that needs the `pkgsCross.ucrtAarch64` (aarch64-w64-mingw32) toolchain fails while compiling compiler-rt's builtins.

## Repro
```
nix build nixpkgs#pkgsCross.ucrtAarch64.stdenv.cc
# or anything pulling that toolchain, e.g.:
nix build nixpkgs#pkgsCross.ucrtAarch64.zlib
```
(host: x86_64-linux; also reproduces cross-from-aarch64-darwin.)

## Error
```
compiler-rt-libc-aarch64-w64-mingw32> [.../clang_rt.builtins-aarch64.dir/atomic.c.obj]
compiler-rt/lib/builtins/atomic.c:60:10: fatal error: 'pthread.h' file not found
   60 | #include <pthread.h>
```
The atomic.c compile line carries `-D_LIBATOMIC_USE_PTHREAD`, added because the
derivation configures the standalone libatomic with
`-DCOMPILER_RT_BUILD_STANDALONE_LIBATOMIC:BOOL=TRUE -DCOMPILER_RT_LIBATOMIC_USE_PTHREAD:BOOL=TRUE`.
The bare aarch64-w64-mingw32 cross sysroot has no `pthread.h` at that bootstrap
stage, so the builtins build fails.

## Scope
- **compiler-rt 21.1.8 (llvmPackages_21).**
- Reproduced on `nixpkgs-unstable` `8a1b0127302ea51e05bf4ea5a291743fac442406` (2026-05-14)
  AND `3e41b24abd260e8f71dbe2f5737d24122f972158` (2026-06-16).
- **`x86_64-w64-mingw32` (`pkgsCross.mingwW64`) is unaffected** — its compiler-rt
  builds fine; only the aarch64 (ucrt) mingw target hits this.

## Suggested fix
For the `*-w64-mingw32` targets, the standalone-libatomic pthread path is wrong
(Windows doesn't use pthreads for libatomic). Disabling
`COMPILER_RT_LIBATOMIC_USE_PTHREAD` / `COMPILER_RT_BUILD_STANDALONE_LIBATOMIC`
for the mingw hostPlatform, or providing winpthreads headers to the builtins
build, should unblock the aarch64-mingw toolchain.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/534236
