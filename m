From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libstdc++: std::call_once hangs after exceptions with pkgsMusl and pkgsStatic
Date: Wed, 09 Dec 2026 16:19:58 +0000
Message-ID: <599902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599902
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

With the musl/libstdc++ toolchain, a C++ program can compile and link successfully but hang when retrying `std::call_once` after its initializer throws. This affects both `pkgsMusl` and `pkgsStatic`, not just static linking. The glibc `pkgs` variant of the reproducer completes normally.

This is the known upstream GCC/libstdc++ problem [PR 66146](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=66146), rather than a newly introduced Nixpkgs regression. Nevertheless, it affects the usability of packages built with these Nixpkgs toolchains. It surfaced while using DwarFS: an exception during once-initialization can turn an error path into a hang. Packages such as `pkgsMusl.dwarfs` and `pkgsStatic.dwarfs` should not need individual workarounds for a standard-library synchronization primitive.

Could Nixpkgs carry a musl-specific libstdc++ fix while the upstream issue remains unresolved?

### Minimal reproducer

Save as `repro.nix`, using upstream Nixpkgs in `NIX_PATH`:
```nix
{ pkgs ? import <nixpkgs> {} }:

let
  mkTest = scope: p: p.stdenv.mkDerivation {
    name = "repro-call-once-${scope}";
    dontUnpack = true;
    dontConfigure = true;

    buildPhase = ''
      echo "Compiling the reproducer..."
      $CXX -std=c++11 -pthread -x c++ -o repro - <<'CPP'
      #include <cstdio>
      #include <mutex>

      int main()
      {
          std::once_flag flag;
          try {
              std::call_once(flag, [] { throw 42; });
          } catch (int value) {
              std::fprintf(stderr, "caught %d\n", value);
          }
          std::fputs("retrying\n", stderr);
          std::call_once(flag, [] { std::fputs("initialized\n", stderr); });
          std::fputs("done\n", stderr);
      }
      CPP
    '';

    doCheck = true;
    checkPhase = ''
      echo "Running the reproducer (5-second timeout)..."
      timeout 5 ./repro
    '';

    installPhase = ''
      install -Dm755 repro "$out/bin/repro"
    '';
  };
in {
  pkgs = mkTest "pkgs" pkgs;
  pkgsMusl = mkTest "pkgsMusl" pkgs.pkgsMusl;
  pkgsStatic = mkTest "pkgsStatic" pkgs.pkgsStatic;
}
```
```console
nix-build repro.nix -A pkgs
nix-build repro.nix -A pkgsMusl
nix-build repro.nix -A pkgsStatic
```
### Expected behaviour

All three executables should print:
```text
caught 42
retrying
initialized
done
```
The first, exceptional execution must not leave the flag permanently active. A subsequent call must be able to initialize it successfully.

### Actual behaviour

`pkgs` completes. Both musl variants stop here:
```text
caught 42
retrying
```
The **compiled executable**, not the compiler, hangs. After five seconds, `timeout` exits with status 124 and the derivation fails in `checkPhase`.

### Environment and verification

- Reproduced on x86_64 Linux with upstream Nixpkgs; the original `<nixpkgs-25-05>` reproducer also hangs with `pkgsMusl`.
- Independently reproduced using the unmodified headers, startup objects, `libstdc++.a`, `libgcc.a` and `libc.a` downloaded from `cache.nixos.org` for Nixpkgs revision `dd3cfcafd3168dacca0c76edcb40f60247041ade` (26.11), GCC 16.2.0 and musl 1.2.6. This additional check used a separate GCC 16.2.0 frontend, with the upstream headers and runtime archives selected explicitly; it was not a full `nix-build` of that revision.
- The musl-only fix below passes exception propagation/retry and a concurrent test with eight threads over sixteen rounds in our downstream SDK. Both static and dynamic musl configurations were checked. No musl source change is needed.

### Possible downstream fix

We use a small internal libstdc++ header, `bits/musl_once.h`, and replace the `__gthread_once(&__once._M_once, &__once_proxy)` call in `<mutex>` with `__musl_gthread_once(&__once._M_once, &__once_proxy)`, **only when building libstdc++ for Linux/musl targets**. The new header also needs to be included from `<mutex>` and installed via libstdc++'s `include/Makefile.am` / `Makefile.in`.

This bypasses `pthread_once` for the C++ operation, resets the active state when an exception escapes, wakes waiters, and rethrows the original exception. It retains the existing `std::once_flag` layout and musl state values; existing call sites need rebuilding to benefit from the header fix.

Internal header used downstream
```cpp
// SPDX-License-Identifier: GPL-3.0-or-later WITH GCC-exception-3.1
// Based on GCC's futex implementation of PR 66146:
// https://gcc.gnu.org/git/?p=gcc.git;a=commit;h=93e79ed391b9c636f087e6eb7e70f14963cd10ad
// Copyright (C) 2020 Free Software Foundation, Inc.

#ifndef _GLIBCXX_MUSL_ONCE_H
#define _GLIBCXX_MUSL_ONCE_H 1

#include <bits/gthr.h>
#include <bits/exception_defines.h>
#include <limits.h>
#include <sys/syscall.h>
#include <unistd.h>

#ifdef _GLIBCXX_HAS_GTHREADS
namespace std _GLIBCXX_VISIBILITY(default)
{
_GLIBCXX_BEGIN_NAMESPACE_VERSION

// Match musl pthread_once: 0 initial, 1 active, 2 done, 3 active with waiters.
// Always wake all waiters on completion or rollback, including old-code waiters.
inline int
__musl_gthread_once(__gthread_once_t *__once, void (*__function)())
{
    static_assert(sizeof(*__once) == sizeof(int), "unexpected musl pthread_once_t");
    if (__atomic_load_n(__once, __ATOMIC_ACQUIRE) == 2) return 0;

    for (;;) {
        int __state = 0;
        if (__atomic_compare_exchange_n(__once, &__state, 1, false, __ATOMIC_ACQ_REL, __ATOMIC_ACQUIRE)) {
            __try {
                __function();
            } __catch (...) {
                __atomic_store_n(__once, 0, __ATOMIC_RELEASE);
                syscall(SYS_futex, __once, 129 /* FUTEX_WAKE_PRIVATE */, INT_MAX);
                __throw_exception_again;
            }
            __atomic_store_n(__once, 2, __ATOMIC_RELEASE);
            syscall(SYS_futex, __once, 129 /* FUTEX_WAKE_PRIVATE */, INT_MAX);
            return 0;
        } else if (__state == 2) {
            return 0;
        } else {
            // EINTR/EAGAIN require rechecking the state, not failing call_once.
            syscall(SYS_futex, __once, 128 /* FUTEX_WAIT_PRIVATE */, __state, nullptr);
        }
    }
}

_GLIBCXX_END_NAMESPACE_VERSION
}
#endif
#endif
```
This follows the direction of GCC's [2020 futex implementation](https://gcc.gnu.org/pipermail/libstdc++/2020-November/051346.html). That implementation was [reverted in 2021](https://gcc.gnu.org/pipermail/libstdc++/2021-March/052188.html) because of glibc's fork-generation ABI. The proposed downstream scope is therefore musl only, not a blanket restoration of the old patch for all Linux targets. Our testing so far is x86_64; this is a proposed fix for review, not a claim of validation on every musl architecture.

### Disclosure

Prepared with OpenAI Codex assistance. The reporter reviewed the reproducer and independently confirmed the upstream Nixpkgs failure.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599902
