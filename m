From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: folly (and thus watchman) on darwin
Date: Sat, 23 May 2026 20:57:33 +0000
Message-ID: <523460.c4526508107@nixpkgs.nixlore.dev>
In-Reply-To: <523460@nixpkgs.nixlore.dev>
References: <523460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523460#issuecomment-4526508107
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are some AI-generated suggestions (I don't feel qualified to evaluate them beyond "plausible", they may be misleading or unhelpful, feel free to ignore; I'm sharing them in the hope that an expert will see immediately whether this is helpful or should be ignored)

--------

## Diagnosis

Compile error in `folly/memory/UninitializedMemoryHacksTest.cpp`:
```
error: use of undeclared identifier '__sanitizer_annotate_contiguous_container'
```
The symbol is an AddressSanitizer interface. Look at how folly decides to call it in [`[folly/memory/UninitializedMemoryHacks.h](https://github.com/facebook/folly/blob/main/folly/memory/UninitializedMemoryHacks.h)`](https://github.com/facebook/folly/blob/main/folly/memory/UninitializedMemoryHacks.h):
```cpp
#if defined(_LIBCPP_HAS_ASAN)
#define FOLLY_ASAN_ANNOTATE_CONTIGUOUS_CONTAINER _LIBCPP_HAS_ASAN
#elif defined(_LIBCPP_HAS_NO_ASAN)
#define FOLLY_ASAN_ANNOTATE_CONTIGUOUS_CONTAINER 0
#else
#define FOLLY_ASAN_ANNOTATE_CONTIGUOUS_CONTAINER 1   // ← fallback: assume ASAN annotations on
#endif

#if FOLLY_ASAN_ANNOTATE_CONTIGUOUS_CONTAINER
  __sanitizer_annotate_contiguous_container(...);     // not declared anywhere
#endif
```
Modern libc++ no longer defines either `_LIBCPP_HAS_ASAN` or `_LIBCPP_HAS_NO_ASAN`. They were removed/centralized in [[LLVM PR #128504 "Remove a bunch of redundant ASan existence checks"](https://github.com/llvm/llvm-project/commit/f25f9e480bd00f467919ec1d6824e533e500f6c3)](https://github.com/llvm/llvm-project/commit/f25f9e480bd00f467919ec1d6824e533e500f6c3) — checks now live in `<__debug_utils/sanitizers.h>` and the public feature macro is `_LIBCPP_HAS_ASAN_CONTAINER_ANNOTATIONS_FOR_ALL_ALLOCATORS`. With both old macros gone, folly's `#else` branch fires and emits an ASan call without `#include <sanitizer/common_interface_defs.h>` and without `-fsanitize=address` providing the declaration → undeclared identifier.

This is darwin-specific because Linux uses libstdc++ (`_GLIBCXX_VECTOR` defined → different code path, lower in the file). Your hydra-check output confirms: `folly.aarch64-darwin` went red today (2026-05-22) after being green on 2026-04-23, while `folly.x86_64-linux` stayed green. Something in the darwin stdenv bumped between those dates — likely a clang/libc++ upgrade (your log shows `clang-wrapper-21.1.8`).

## Workarounds

1. **Cleanest patch** for the folly derivation — force the "no ASAN annotations" branch:
   ```nix
   folly = super.folly.overrideAttrs (old: {
     env = (old.env or {}) // {
       NIX_CFLAGS_COMPILE = (old.env.NIX_CFLAGS_COMPILE or "") + " -D_LIBCPP_HAS_NO_ASAN";
     };
   });
   ```
   This makes folly's preprocessor pick the `#elif defined(_LIBCPP_HAS_NO_ASAN)` branch → `FOLLY_ASAN_ANNOTATE_CONTIGUOUS_CONTAINER 0` → no call emitted, no undeclared symbol.

2. **Or** patch folly to also include `<sanitizer/common_interface_defs.h>` when the macro is on (real fix; upstream-worthy).
