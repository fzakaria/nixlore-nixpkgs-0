From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: llvmPackages_21 -> llvmPackages_22
Date: Tue, 28 Jul 2026 03:13:06 +0000
Message-ID: <524570.c5099503011@nixpkgs.nixlore.dev>
In-Reply-To: <524570@nixpkgs.nixlore.dev>
References: <524570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524570#issuecomment-5099503011
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After-action report from having my machine grind on this on Linux. No Darwin report.

## compiler-rt bootstrap fails on aarch64: missing sys/auxv.h

`pkgsCross.aarch64-multiplatform.pkgsLLVM.hello` failed while building the libc-less bootstrap `compiler-rt`:
```
compiler-rt/lib/builtins/cpu_model/aarch64.c:51:10: fatal error: 'sys/auxv.h' file not found
```
Why? LLVM 22 refactored LSE-atomics runtime detection into `cpu_model/aarch64.c` with per-OS `.inc` files, related to the refactor around [llvm/llvm-project#116706](https://github.com/llvm/llvm-project/pull/116706). The `#elif defined(__linux__)` branch unconditionally does `#include <sys/auxv.h>`. The bootstrap `compiler-rt-no-libc` stage builds before any libc exists, so the header is absent. The existing `COMPILER_RT_DISABLE_AARCH64_FMV` workaround (from [NixOS/nixpkgs#393603](https://github.com/NixOS/nixpkgs/issues/393603)) does not help since the new include sits outside the `DISABLE_AARCH64_FMV` guard.

Upstream status is apparently unreported. LLVM `main` still has the unguarded include, and issue/PR searches found nothing.

I resolved this by adding a `postPatch` in `pkgs/development/compilers/llvm/common/compiler-rt/default.nix` rewriting both `#elif defined(__linux__)` branches to `#elif defined(__linux__) && __has_include(<sys/auxv.h>)`, so the libc-less build falls through to the stub (LSE detection disabled, matching the "unimplemented" path). aarch64 cross build succeeds with this. riscv64 was unaffected.

I'm not too happy with this and wouldn't ship it.

## Firefox: clang 22 rejects the `wasm32-wasi` target triple

 `firefox` failed in configure:
```
clang: error: argument '--target=wasm32-wasi' is deprecated, use --target=wasm32-wasip1 instead [-Werror,-Wdeprecated]
ERROR: Can't find clock() in wasi sysroot.
```
Firefox's RLBox sandbox compiles against `pkgsCross.wasi32`, whose triple is `wasm32-unknown-wasi`. clang 22 deprecated the `wasm32-wasi` triple in favor of `wasm32-wasip1`, and mach's configure probes the wasi compiler with `-Werror`, turning the deprecation warning into a hard failure.

To resolve this, I cherry-picked the open PR [NixOS/nixpkgs#537429](https://github.com/NixOS/nixpkgs/pull/537429) ("systems: rename extant wasi targets to wasip1"). Firefox 153.0 then built and runs.

That PR, or a version of it, is a prerequisite for this PR to land.
