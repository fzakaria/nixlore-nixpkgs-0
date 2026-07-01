From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ctranslate2
Date: Wed, 01 Jul 2026 17:46:28 +0000
Message-ID: <537514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537514
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Disclosure (automation/AI policy):** the root-cause analysis, wording, and log formatting in this report were produced with LLM assistance (Claude), reviewed by a human before submission.

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Enable CUDA for `ctranslate2` — any configuration that sets `cudaSupport = true`, or directly `ctranslate2.override { withCUDA = true; }` — on the default `cudaPackages` (12.9).
2. Build it:
   ```
   nix-build -A ctranslate2 --arg config '{ cudaSupport = true; allowUnfree = true; }'
   ```
3. Compilation of `src/ops/awq/dequantize_gpu.cu` aborts in `ptxas`.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

Hydra builds only the default `cudaSupport = false` (CPU) variant, which succeeds; the CUDA variant is never built, so CI stays green.

### Link to Hydra build job

_N/A_

### Relevant log output

```console
[ 44%] Building NVCC (Device) object CMakeFiles/ctranslate2.dir/src/ops/awq/ctranslate2_generated_dequantize_gpu.cu.o
ptxas .../dequantize_gpu.ptx, line 145; error   : Feature 'f16 arithemetic and compare instructions' requires .target sm_53 or higher
ptxas .../dequantize_gpu.ptx, line 151; error   : Feature 'f16 arithemetic and compare instructions' requires .target sm_53 or higher
  [ ...16 more identical f16 / sm_53 errors... ]
ptxas fatal   : Ptx assembly aborted due to errors
CMake Error at ctranslate2_generated_dequantize_gpu.cu.o.Release.cmake:278 (message):
  Error generating file
  .../src/ops/awq/ctranslate2_generated_dequantize_gpu.cu.o
make[2]: *** [CMakeFiles/ctranslate2.dir/build.make:238: .../awq/ctranslate2_generated_dequantize_gpu.cu.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:390: CMakeFiles/ctranslate2.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```

### Additional context

Root cause:

- `ctranslate2` compiles its CUDA sources through CMake’s **legacy FindCUDA** module (`find_package(CUDA)` + `cuda_add_library`), which takes GPU architecture flags only from `CUDA_NVCC_FLAGS`.
- `setupCudaHook` supplies the configured architectures via `CMAKE_CUDA_ARCHITECTURES` / `CUDAARCHS`. Those are honored only by the modern `enable_language(CUDA)` support; the legacy FindCUDA path ignores them.
- The package’s `postPatch` strips `list(APPEND CUDA_NVCC_FLAGS ${ARCH_FLAGS})` (removed in #536525 to stop CUDA 13 rejecting the auto-detected `compute_53`). Nothing else populates `CUDA_NVCC_FLAGS`, so `nvcc` gets no `-gencode`/`-arch` and falls back to its built-in default — **`sm_52` on `cudaPackages` 12.x, the current default**.
- The AWQ dequantize kernel emits fp16x2 PTX (`sub.f16x2`, `fma.rn.f16x2`), which require `sm_53` or higher, so `ptxas` aborts.
- Setting `cudaCapabilities` does not help, because the legacy path ignores the resulting `CMAKE_CUDA_ARCHITECTURES`. On `cudaPackages_13` the default arch (`sm_75`) is high enough, which masks the failure there.
- The same failure reaches every CUDA-enabled dependent: `python3Packages.faster-whisper`, `whisperx`, `wyoming-faster-whisper`, `libretranslate`, `whisper-ctranslate2`.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.94, NixOS, 26.11 (Zokor), 26.11.20260630.e52c192`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/azw28p83b4vpz0r19sisv7baywjawsr1-source`
```

### Notify maintainers

@hexa @misuzu

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537514
