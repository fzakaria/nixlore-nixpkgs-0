From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] cudaPackages: add CUDA 13.5, make it the default, update redists
Date: Wed, 04 Nov 2026 17:17:34 +0000
Message-ID: <583245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583245
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `cudaPackages_13_5` (CUDA 13.5.0), makes it the default `cudaPackages_13` (and so `cudaPackages`), and updates nvImageCodec. Every other CUDA redistributable is already at its newest release.

This PR has been evaluated but not built yet; see "Testing" below. Hydra should watch the areas listed under "Known risks".

## Commits

| Commit | Notes |
|---|---|
| `cudaPackages_13_5`: init at 13.5.0 | New manifest `cuda/redistrib_13.5.0.json` (NVIDIA's, verbatim). `nvcc.nix` gets a `"13.5"` entry. `cuda_compat` comes from driver 620.70.06. It also includes the fixes the 13.5 releases need: `libcurand` gets `cuda_cudart`, `nsight_systems` uses Boost 1.91, and `cuda-samples` gets a `thrust/tuple.h` include. Details below. |
| `rapids-cmake`: accept newer CCCL releases | `rapids_cpm_cccl` in rapids-cmake 26.08 calls `find_package(CCCL 3.4.3 EXACT)` (`rapids-cmake/cpm/cccl.cmake`, line 108), and only CUDA 13.4 ships CCCL 3.4.3. With CUDA 13.5 (CCCL 3.5.0), `rmm`, `raft` and `cuvs` failed at configure time. `cuco` configured anyway, but without finding CCCL. CCCL's package version file accepts any newer release with the same major version, so a `postPatch` drops `EXACT`, and RAPIDS 26.08 stays available in every set from CUDA 13.4 on. I found no upstream issue or PR about this, and rapids-cmake 26.10 and `main` still use `EXACT`. |
| `cudaPackages.nvimgcodec`: 0.9.0 -> 0.10.0 | Has breaking changes (see the release notes review). DALI 2.4.0 requires nvImageCodec older than 0.10, so it gets the nvImageCodec 0.10 commit of https://github.com/NVIDIA/DALI/pull/6608, which is still open. That commit is vendored and applies to 2.4.0 unchanged. |
| `python3Packages.cuda-bindings`: use 13.4.4 with CUDA 13.5 | There is no cuda-bindings release for CUDA 13.5 yet, so evaluating cuda-bindings, and everything that depends on it, threw "Unsupported cuda-bindings version: 13.5". Since 13.4, the bindings are pre-generated, so 13.4.4 builds against CUDA 13.5 and uses only CUDA 13.4 APIs. |
| `cudaPackages_13`: 13.4.3 -> 13.5.0 | The default switch, following https://github.com/NixOS/nixpkgs/pull/568658. `cudaPackages` is `recurseIntoAttrs cudaPackages_13`, so it moves too. |

## Versions

| Component | Version | Source |
|---|---|---|
| CUDA 13.5 | init at 13.5.0 | https://developer.download.nvidia.com/compute/cuda/redist/redistrib_13.5.0.json |
| CUDA 12.6, 12.8, 12.9, 13.0, 13.1, 13.2, 13.3, 13.4 | No new release; 12.6.3, 12.8.2, 12.9.2, 13.0.3, 13.1.2, 13.2.2, 13.3.1 and 13.4.3 are still the newest. | https://developer.download.nvidia.com/compute/cuda/redist/ |
| nvidia-driver (`cuda_compat`) | 620.70.06 added for CUDA 13.5; 615.71.10 is still the newest for CUDA 13.4. | https://developer.download.nvidia.com/compute/nvidia-driver/redist/ |
| nvImageCodec | 0.9.0 -> 0.10.0 | https://github.com/NVIDIA/nvImageCodec/releases/tag/v0.10.0 |
| cuBLAS (standalone) | No new release (13.8.2 is the newest); CUDA 13.5's cuBLAS 13.10.0.20 has no standalone patch release. | https://developer.download.nvidia.com/compute/cublas/redist/ |
| cuBLASMp 0.11.0, cuDNN 9.27.0, cuDSS 1.0.0, cuQuantum 26.09.0, cuSOLVERMp 0.9.1, cuSPARSELt 0.10.0, cuTENSOR 2.8.1, NPP+ 0.10.0, nvCOMP 6.0.0, nvJPEG2000 0.12.0, NVPL 26.10, nvTIFF 0.9.0 | No new release | https://developer.download.nvidia.com/compute/ (each `<name>/redist/` index) |
| MathDx | No new release (26.10.0) | https://docs.nvidia.com/cuda/mathdx/release_notes.html |
| TensorRT | No new release (11.4) | https://github.com/NVIDIA/TensorRT/releases |
| DALI 2.4.0, NCCL 2.32.3-1, NVSHMEM 3.8.0-0, cudnn-frontend 1.32.1, CUTLASS 4.8.1, nccl-tests 2.21.1, GDRCopy 2.6, nvbandwidth 0.10.0 | No new release (cudnn-frontend has only 1.33.0 pre-releases). | GitHub releases |

Not updated here, though newer tags exist:
- RAPIDS (`rmm`, `raft`, `cuvs`) 26.08 -> 26.10, which needs rapids-cmake and rapids-logger bumps.
- NVTX 3.6.0 -> 3.7.0 (tag only). It adds discovery of an NVTX injection library through the CUDA driver, and goes with `python3Packages.nvtx` 0.2.17.
- cuda-samples: the CUDA 13 sets deliberately use the 13.0 samples.

NVIDIA has since republished 13.4.3's `windows-arm64` archives for cuFFT, cuRAND, cuSOLVER, cuSPARSE and NPP with new hashes. Nixpkgs doesn't use those archives, so the 13.4.3 manifest is left as is.

## Release notes review

At the time of writing, NVIDIA had not published the CUDA 13.5 documentation: https://docs.nvidia.com/cuda/cuda-toolkit-release-notes/index.html still shows 13.4 Update 2, and the archive page for 13.5.0 doesn't exist yet. So for CUDA 13.5 and its libraries, what follows comes from the 13.5.0 archives compared with 13.4.3's:
- nvcc's and ptxas's target lists;
- `crt/host_config.h`;
- sonames, `DT_NEEDED` entries and exported symbols of every library, compared on linux-sbsa;
- CCCL's headers and release notes.

The commits link the release notes URL NVIDIA will use.

| Component | Release notes | What changed, and where it is encoded |
|---|---|---|
| CUDA 13.5: nvcc and PTX | https://docs.nvidia.com/cuda/archive/13.5.0/cuda-toolkit-release-notes/index.html (not published yet), https://docs.nvidia.com/cuda/parallel-thread-execution/#release-notes | No GPU architectures were added or dropped. `nvcc --list-gpu-code` and `--list-gpu-arch` are the same as 13.4's (sm_75, 80, 86, 87, 88, 89, 90, 100, 103, 107, 110, 120 and 121), and ptxas knows the same `a`/`f` variants, so `_cuda/db/bootstrap/cuda.nix` doesn't change. PTX ISA goes from 9.4 to 9.5. The default capabilities are unchanged (below). Compiling a kernel for the default capabilities gives no warnings with either nvcc. |
| CUDA 13.5: host compilers | https://docs.nvidia.com/cuda/cuda-installation-guide-linux/index.html#host-compiler-support-policy | `crt/host_config.h` is byte-identical to 13.4's: GCC up to 16 and Clang up to 22. `_cuda/db/bootstrap/nvcc.nix` gets an identical `"13.5"` entry, and its 13.4 entry now links the 13.4.3 archive. `backendStdenv` uses GCC 16.2 for both. |
| CUDA 13.5: CCCL 3.5.0 | https://github.com/NVIDIA/cccl/releases/tag/v3.5.0 | Deprecates `cub::ChainedPolicy`, the CUB dispatch structs, several agent policies and `cub::DeviceCount*`, and removes some internal headers. The Thrust headers some CUDA samples include no longer pull in `thrust/tuple.h`, so `cuda-samples` adds the include (init commit). rapids-cmake 26.08 requires CCCL 3.4.3 exactly, so it now accepts newer releases (see the `rapids-cmake` commit). `rmm` 26.08 compiles against CCCL 3.5.0; `raft`, `cuvs` and `cuco` haven't been built. The `make_tma_descriptor` backport in `cccl.nix` was already limited to CUDA older than 13.5, since CCCL 3.5.0 has the fix. |
| CUDA 13.5: cuRAND 10.4.5.25 | (toolkit notes) | `libcurand.so` gains `DT_NEEDED libcudart.so.13`, so `libcurand.nix` adds `cuda_cudart` from CUDA 13.5 (init commit). |
| CUDA 13.5: Nsight Systems 2026.5.2.323 | (toolkit notes) | Links against Boost 1.91, so `nsight_systems.nix` uses `boost191` from CUDA 13.5 (init commit). |
| CUDA 13.5: `cuda_documentation` | (toolkit notes) | Removed from the manifest; nothing in the tree uses it. |
| CUDA 13.5: cuBLAS 13.10.0.20, cuFFT 12.5.0.14, cuSOLVER 12.4.1.2, cuSPARSE 12.9.4.2, NPP 13.2.0.93, nvJPEG 13.3.2.43, cuFile 1.20.0.107, NVRTC, nvJitLink, nvFatbin, CUPTI, cudart | (toolkit notes) | Nothing actionable. Sonames are unchanged, and no public exported symbol was removed. Details: nvFatbin's exports are now versioned (`@@libnvfatbin.so.13`); cuSPARSE adds `cusparseSpMatConvert*`; nvJitLink adds `*_13_5` entry points; and the cudart driver stub adds `cuFabricCpyBatchAsync`, `cuNvtxGetInjectionInitializer` and `cuTensorMapSetAllocationClass`. cuBLAS no longer needs libstdc++. cuSPARSE now needs libstdc++ and cuFile libdl, which auto-patchelf resolves. |
| CUDA 13.5: CVEs | (toolkit notes) | No security notes available yet. |
| nvidia-driver 620.70.06 (`cuda_compat`) | https://docs.nvidia.com/datacenter/tesla/tesla-release-notes-620-70-06/index.html | Nothing actionable. The Confidential Computing attestation ABI change and the known issues concern the driver itself. Driver 620.70.06's manifest is the first that lists `cuda_compat`; the manifest README and the `cuda-modules` README now say so. |
| nvImageCodec 0.10.0 | https://github.com/NVIDIA/nvImageCodec/releases/tag/v0.10.0 | Breaking changes: `nvimgcodecExecutionParams_t` grew; `MAKE_SEMANTIC_VERSION` was renamed `NVIMGCODEC_MAKE_SEMANTIC_VERSION`; only the documented C API is exported; and images with a non-identity orientation can no longer be encoded. DALI gets the upstream compatibility commit. The release hardens many decoders and parsers against malformed input, but names no CVEs. OpenCV 4.9 or newer is required, and Nixpkgs has 4.13. |
| DALI 2.4.0 | https://github.com/NVIDIA/DALI/pull/6608 | The nvImageCodec 0.10 support commit is vendored (`dali/nvimgcodec-0.10.patch`). |
| cuda-bindings 13.4.4 | https://nvidia.github.io/cuda-python/cuda-bindings/latest/release/13.4.4-notes.html | No 13.5 release yet, so CUDA 13.5 maps to the 13.4 bindings (`cuda-bindings/default.nix`). |
| Every component without a new release | | Nothing to review. |

## Default switch: `cudaPackages_13` 13.4.3 -> 13.5.0

`cudaPackages` follows `cudaPackages_13`, so it moves as well.

**Rebuilds.** I ran a full CI evaluation (`ci/eval`, `singleSystem`) of the commit before the switch and of the switch commit, without and with `cudaSupport = true`:

| System | `cudaSupport` | Changed attributes | Distinct changed output paths | Removed attributes |
|---|---|---|---|---|
| x86_64-linux | false | 136 | 312 | 1 |
| x86_64-linux | true | 2232 | 4066 | 1 |
| aarch64-linux | false | 135 | 329 | 1 |
| aarch64-linux | true | 2058 | 3793 | 1 |

The removed attribute is `cudaPackages.cuda_documentation`, which is no longer in the manifest. The changed attributes include `cudaPackages.{rmm,raft,cuvs,cuco}`. Changed heavy consumers with `cudaSupport` include `python3Packages.{torch,torchvision,jax,cupy,onnxruntime,opencv4,xgboost,faiss,triton}`, `python313Packages.tensorflow`, `onnxruntime`, `opencv4`, `blender`, `ffmpeg-full`, `faiss`, `xgboost`, `llama-cpp`, `ollama` and `tests.cuda`.

**Supported GPU architectures and host compilers.** Neither changes:
- The default `cudaCapabilities` are the same for `cudaPackages_13_4`, `cudaPackages_13_5` and the default set, before and after the switch: `7.5 8.0 8.6 8.9 9.0 10.0 10.3 10.7 12.0 12.1`.
- `flags.gencodeString` is the same: SASS for those capabilities, plus `compute_121` PTX.
- `backendStdenv` uses GCC 16.2.0 with both.

**Known regressions.** None known from evaluation: apart from `cuda_documentation`, everything that evaluated with CUDA 13.4 evaluates with 13.5.

## Known risks for Hydra

- **The default switch.** It rebuilds every CUDA consumer (about 2200 attributes per platform with `cudaSupport`), and none of them was built for this PR.
- **CCCL 3.5.** It deprecates several CUB APIs and no longer includes some headers transitively, so consumers that use Thrust or CUB may fail to compile. The CUDA samples hit this (`thrust::make_tuple`). Packages that build with `-Werror` and use the deprecated CUB APIs may fail too.
- **RAPIDS 26.08 with CCCL 3.5.0.** `rmm` builds. `raft`, `cuvs` and `cuco` now use CCCL 3.5.0, which RAPIDS 26.08 wasn't released against; CCCL 3.5's CUB deprecations or removed headers may break them.
- **Running on older drivers.** Code built with CUDA 13.5 runs on CUDA 13.x drivers through minor version compatibility. PTX from CUDA 13.5 (ISA 9.5) needs driver 620 or `cuda_compat` to be JIT-compiled.
- **Capabilities and host compilers.** No new capabilities, and host compiler bounds identical to 13.4's. Both were derived from the archives, because NVIDIA's documentation isn't published yet.
- **API and ABI changes.**
  - nvImageCodec 0.10 (the C struct layout and the macro rename) and its consumer, DALI.
  - cuda-bindings 13.4.4 used with CUDA 13.5.
  - nvFatbin's newly versioned symbols.
  - cuRAND's new dependency on cudart.
  - Nsight Systems on Boost 1.91.

## Testing

Evaluated, not yet built. Before this PR's scope was cut back to evaluation only, some builds had already run. They are listed here for information, but they are not a complete build of this PR:
- x86_64-linux, `cudaCapabilities = [ "8.9" ]`:
  - every available redistributable in `cudaPackages_13_5`, `saxpy`, and the `cuda_nvcc` tests;
  - the `gpuCheck`s of `cuda_nvcc`, `saxpy`, `mathdx`, `nvcomp` and `cudnn_jit` (`saxpy` ran with runtime 13050);
  - `cuda-samples` with the fix.
- aarch64-linux:
  - every available redistributable in `cudaPackages_13_5`;
  - with `cudaCapabilities = [ "12.1" ]`: `saxpy`, the `cuda_nvcc` tests, `nccl`, `cudnn-frontend`, `python3Packages.cuda-bindings` and `nvimgcodec` 0.10.0 (for `cudaPackages_13_5` and `cudaPackages_13_4`);
  - `cuda_compat` for 13.5 and 13.4, with `enableCudaDriverCompat`.
- On a GB10 (sm_121), the `cuda_nvcc` gpu-check programs (whole-program and `-dlto`) and `saxpy` ran successfully with CUDA 13.5.
- These failed:
  - `xgboost` with CUDA fails on master too, with CUDA 13.4 (`thrust::make_reverse_iterator`).
  - `ffmpeg-full` with `cudaSupport` fails at configure time with `rubberband >= 1.8.1 not found`. I did not confirm whether it also fails on master.
  - `nvimgcodec` for CUDA 12.6 and 12.8 fails with `nvtx3/nvtx3.hpp: No such file or directory`, as 0.9.0 does on master.
- After the `rapids-cmake` change, I built `cudaPackages.rmm` on x86_64-linux against the new default (CUDA 13.5, default capabilities). CMake used CCCL 3.5.0 (`CPM: Using local package CCCL@3.5.0.0`), and all 47 build steps passed.
- Not built: `raft`, `cuvs`, `cuco`, the heavy consumers (`torch`, `jax`, `onnxruntime`, `opencv`, `blender`, …), DALI, and anything for Jetson.

Evaluation, with `allowAliases = false` and `checkMeta = true`:
- I evaluated the redistributables and main consumers of every `cudaPackages*` set on x86_64-linux (`[ "8.9" ]`), aarch64-linux (`[ "12.1" ]`) and aarch64 Jetson (`[ "8.7" ]`). Compared with master, the only changes are the new set, nvImageCodec's version, and the attributes listed above. `cudaPackages_13_5` evaluates the same packages as `cudaPackages_13_4` on every platform, apart from `cuda_documentation`.
- The full CI evaluation above passed on both systems, with and without `cudaSupport`.

I spot-checked these hashes by downloading the archives:
- the linux-sbsa `cuda_nvcc`, `cuda_crt` and `libcurand` archives of 13.5.0;
- both `cuda_compat` archives of 620.70.06.

`ci.fmt.check` and `ci.nixpkgs-vet` pass.

## Follow-ups

- RAPIDS 26.10, which pins CCCL 3.5.0.
- cuda-bindings 13.5, once released.
- NVTX 3.7.0.
- Updating DALI once it supports nvImageCodec 0.10 itself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583245
base-commit: dd75b0f76296941cae76c47cbcbd3e991142d050
