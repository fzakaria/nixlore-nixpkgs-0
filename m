From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ollama: 0.24.0 -> 0.30.4
Date: Thu, 04 Jun 2026 08:39:47 +0000
Message-ID: <527892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527892
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Bump ollama from 0.24.0 to 0.30.4 (2026-06-03 final release, promoted from rc1 the same day).

Necessary downstream changes folded into the bump:

- **llama.cpp now consumed via CMake FetchContent**, not vendored. Pre-stage the pinned llama.cpp commit (read from upstream's `LLAMA_CPP_VERSION` file — currently `b9493`) as a `fetchFromGitHub` derivation, and apply Ollama's compat patch in `postPatch`. When `FETCHCONTENT_SOURCE_DIR_LLAMA_CPP` is set, neither `cmake/local.cmake` nor `llama/server/CMakeLists.txt` auto-applies the patch (the parent's `ExternalProject_Add` passes `OLLAMA_LLAMA_CPP_SKIP_COMPAT_PATCH=ON` to the child build), so the caller has to. The `apply-patch.cmake` script is idempotent.

- **Per-accelerator runner builds gated by `OLLAMA_LLAMA_BACKENDS`.** Since 0.30, `cmake/local.cmake` splits the llama.cpp build into per-runner sub-projects gated by an `OLLAMA_LLAMA_BACKENDS` cache list. Without setting it, only the CPU runner is built — `ollama-cuda` / `ollama-rocm` / `ollama-vulkan` would all silently fall back to CPU at runtime, with `libggml-{cuda,hip,vulkan}.so` absent from `$out/lib/ollama`. Map the package's `acceleration` value to the cmake backend name the elseif chain accepts:
  - `cuda` → `cuda_v${cudaMajor}` (cuda_v12 / cuda_v13)
  - `rocm` → `rocm_v${rocmMajor}_${rocmMinor}` (rocm_v7_1 / rocm_v7_2)
  - `vulkan` → `vulkan`

- **`cmd/launch/*_test.go` removed.** These are integration tests for user-facing CLI launchers (claude, qwen, cline, codex, kimi, droid, openclaw, hermes, …) that install the target binary via `npm` and then exec it on PATH. Both prerequisites are unavailable in the nix sandbox, so the launch subpackage's tests can't pass here. Same precedent as the existing darwin Metal test removals.

- **RPATH cleanup in `preFixup`.** The llama.cpp sub-build is driven by `ExternalProject_Add` and does not inherit the parent's `CMAKE_SKIP_BUILD_RPATH` setting, so its `.so` payloads end up with build-dir entries in RPATH. Strip with `patchelf --shrink-rpath --allowed-rpath-prefixes /nix/store` in `preFixup`; `$ORIGIN` is preserved unconditionally (non-absolute entries always allowed in patchelf's `shrinkRPath`) so peer-lib lookup in `$out/lib/ollama` still works.

Drive-by cleanup: deadnix + statix passes (overrideModAttrs unused lambda args → `_:_`, `inherit (rocmPackages) stdenv;` / `inherit (vulkan-tools) stdenv;` for `buildGoModule.override`, drop unused `coreutils` input — the old launch-test substitutions that needed coreutils are dropped along with the tests).

Release notes:
- https://github.com/ollama/ollama/releases/tag/v0.30.4
- https://github.com/ollama/ollama/releases/tag/v0.30.0

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux (CUDA variant deployed end-to-end against a real RTX 5060 Ti; daemon serves `{"version":"0.30.4"}`)
- [x] Tested via `nixpkgs-review rev HEAD` — all variants (`ollama`, `ollama-cuda`, `ollama-rocm`, `ollama-vulkan`) and their NixOS tests built green locally
- [x] `nix.conf` sandboxing enabled
- [x] Tested basic functionality (model load on GPU, version match)
- [x] Format/lint pass (`nixfmt`, `deadnix`, `statix`)

🤖 Assisted by Claude

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527892
base-commit: dfdf62bc24e17110f5af16cfec94ff957659a728
