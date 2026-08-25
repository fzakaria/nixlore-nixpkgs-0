From: "jsjeges" <jsjeges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] emscripten: fix `-fwasm-exceptions` link failure
Date: Tue, 25 Aug 2026 12:14:15 +0000
Message-ID: <556385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556385
X-GitHub-Login: jsjeges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

With the nixpkgs `emscripten` package, compiling any C++ program with `-fwasm-exceptions` fails to link:
```
wasm-ld: error: undefined symbol: _Unwind_CallPersonality
```
`-fwasm-exceptions` is the clang flag that implements C++ exceptions with the native WebAssembly exception instructions.

Tested with emscripten 6.0.6 and 6.0.8.

## Cause

- Nixpkgs builds emscripten with the generic `llvmPackages` release LLVM (currently 22.1.8), not the llvm-project `main` commit that emsdk pins.
  - `pkgs/development/compilers/emscripten/default.nix` already patches emscripten's `EXPECTED_LLVM_VERSION` check to allow this pairing.
- Release LLVM (<= 22.x) compiles `catch` handlers to call the helper `_Unwind_CallPersonality`
  - ([`WasmEHPrepare.cpp`, release/22.x](https://github.com/llvm/llvm-project/blob/release/22.x/llvm/lib/CodeGen/WasmEHPrepare.cpp)).
  - LLVM's own libunwind defines that helper ([`Unwind-wasm.c`, release/22.x](https://github.com/llvm/llvm-project/blob/release/22.x/libunwind/src/Unwind-wasm.c)).

- llvm-project [#209282](https://github.com/llvm/llvm-project/pull/209282) removed the helper
  - generated code now calls the personality function `__gxx_wasm_personality_v0` directly.

- Emscripten's vendored runtime follows llvm `main`, so 6.0.x ships only the new scheme
  - [`Unwind-wasm.c` (tag 6.0.6)](https://github.com/emscripten-core/emscripten/blob/6.0.6/system/lib/libunwind/src/Unwind-wasm.c) no longer defines `_Unwind_CallPersonality`
  - [`cxa_personality.cpp` line 1126 (tag 6.0.6)](https://github.com/emscripten-core/emscripten/blob/6.0.6/system/lib/libcxxabi/src/cxa_personality.cpp#L1126) defines `__gxx_wasm_personality_v0`.

### Summary

The release-LLVM compiler calls a function that no emscripten runtime library defines.

## Approach

- Restore `_Unwind_CallPersonality` in the bundled libunwind, as a forwarder to `__gxx_wasm_personality_v0`; restoring the existing mechanism before this bug was introduced ([see #209282](https://github.com/llvm/llvm-project/pull/209282)).

## How to reproduce

`throw.cpp`:
```cpp
#include <cstdio>
int main() {
  try { throw 42; } catch (int e) { std::printf("caught %d\n", e); }
}
```
```console
$ em++ -fwasm-exceptions throw.cpp -o throw.js
$ node throw.js
```
- Before this pr:
  - the final link fails with `undefined symbol: _Unwind_CallPersonality`.
- This PR:
  - the build completes and `node throw.js` prints `caught 42`

## Testing

- 33 packages impacted, 29 build, including `emscripten`
- 4 failures:`emscriptenPackages.{json_c, libxml2, xmlmirror, zlib}`
  - These are existing failures on master
    - existing issues tracking these failures:
      - [#339349](https://github.com/NixOS/nixpkgs/issues/339349)
      - [#502641](https://github.com/NixOS/nixpkgs/issues/502641)

## Disclosure

An LLM tool (Claude Code, model Claude Fable 5) helped diagnose the problem and draft this PR.
I reviewed and tested the change.

---

## Things done

- [x] Built on platform(s): x86_64-linux
- [ ] Tested, as applicable: NixOS tests — none exist for emscripten
- [x] Tested compilation of all packages that depend on this change: `nixpkgs-review wip` — 29 of 33 built; the 4 failures are pre-existing on master (see Testing)
- [x] Tested basic functionality of all binary files: the `em++ -fwasm-exceptions` test program compiles and runs
- [x] Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556385
base-commit: 8dfcbdf74afbea5cecc1f8d8f8a149aeae9f563a
