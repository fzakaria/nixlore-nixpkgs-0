From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] onnxruntime: build the LLM CUDA sources for SM120+ real architectures
Date: Tue, 13 Oct 2026 20:24:32 +0000
Message-ID: <573755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573755
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

With `cudaCapabilities` containing only SM120+ real architectures (e.g. `[ "12.1a" ]` for DGX Spark / GB10), onnxruntime builds but `libonnxruntime_providers_cuda.so` has undefined `MoeGemmRunner` symbols, so the CUDA (and TensorRT) execution providers fail to load.

`cmake/external/cuda_configuration.cmake` rewrites `121a` to `121a-real`, and the general LLM CUDA sources are filtered with `onnxruntime_filter_cuda_archs(... MIN_SM 75 EXCLUDE_SM120_REAL)`. That leaves an empty architecture list, so `onnxruntime_providers_cuda_llm` is never built.

## Fix

Only apply `EXCLUDE_SM120_REAL` on MSVC, which is the same change upstream made in microsoft/onnxruntime@f1d07f0d15d91ba4be889b7f0b02f304329bed89. That commit is included in 1.30.0, so this patch can be dropped by #569116. It doesn't apply to 1.27.1 (4 of 6 hunks fail), so this is a minimal local patch rather than a `fetchpatch`.

This is pre-existing on master and not caused by any recent CUDA bump.

## Testing

- aarch64-linux, `cudaCapabilities = [ "12.1a" ]` (GB10):
  - `Built target onnxruntime_providers_cuda_llm`
  - 0 undefined `MoeGemmRunner` symbols
  - sessions run on the TensorRT and CUDA execution providers; output matches the CPU provider within 5.6e-3 max abs error
- x86_64-linux, `cudaCapabilities = [ "8.9" "12.0" ]`:
  - `python3Packages.onnxruntime` builds
  - `onnxruntime_providers_cuda_llm` is built
  - 0 undefined `MoeGemmRunner` symbols

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573755
base-commit: 756e72cb44cdc334d5379299ec350eaa05acd522
