From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] cudaPackages: update cuBLAS, cuBLASMp, cuDSS, nvJPEG2000, nvTIFF, NVPL and MathDx
Date: Fri, 30 Oct 2026 20:00:24 +0000
Message-ID: <581112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581112
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the CUDA redistributables in `pkgs/development/cuda-modules/_cuda/manifests` that have newer releases, one commit per update. Manifests are NVIDIA's, verbatim plus a trailing newline, except MathDx's, which is made by hand as its README describes. Manifests no package set pins any longer are removed.

| Commit | Release notes | Notes |
|---|---|---|
| `cudaPackages_12_9.libcublas`: 12.9.2.10 -> 12.9.3.13 | [cuBLAS patch releases](https://docs.nvidia.com/cuda/cublas-patch-release-notes/) | New pin: 12.9.3 "Applies to CUDA Toolkit 12.9 Update 2", whose cuBLAS is 12.9.2.10. |
| `cudaPackages_13_0.libcublas`: 13.1.1.3 -> 13.1.2.11 | same | New pin: 13.1.2 "Applies to CUDA Toolkit 13.0 Update 3", whose cuBLAS is 13.1.1.3. |
| `cudaPackages_13_2.libcublas`: 13.4.2.4 -> 13.4.3.11 | same | 13.4.3 applies to CUDA 13.2 Update 2. |
| `cudaPackages_13_3.libcublas`: 13.6.2.16 -> 13.6.3.23 | same | 13.6.3 applies to CUDA 13.3 Update 1. |
| `cudaPackages.libcublasmp`: 0.10.0 -> 0.11.0 | [cuBLASMp](https://docs.nvidia.com/cuda/cublasmp/release_notes/index.html) | Requirements unchanged (NCCL 2.29.2+, CUDA 12 and 13); cuSOLVERMp still needs cuBLASMp 0.9.1+. |
| `cudaPackages.libcudss`: 0.8.0 -> 1.0.0 | [cuDSS](https://docs.nvidia.com/cuda/cudss/release_notes.html) | Breaking API changes and soname `libcudss.so.1`. cuDSS now links against NVRTC (`libnvrtc.so.12`/`.13`), so `cuda_nvrtc` is an input and is added to the static CMake target's link directories, which now list `nvrtc`. Still built for CUDA 12 and 13. |
| `cudaPackages.libnvjpeg_2k`: 0.11.0 -> 0.12.0 | [nvJPEG2000](https://docs.nvidia.com/cuda/nvjpeg2000/releasenotes.html) | Same platforms and CUDA variants. |
| `cudaPackages.libnvtiff`: 0.8.0 -> 0.9.0 | [nvTIFF](https://docs.nvidia.com/cuda/nvtiff/releasenotes.html) | Fixes CVE-2025-33262. Requires nvCOMP 6.0+, which every set has. |
| `cudaPackages.nvpl`: 26.5 -> 26.10 | [NVPL](https://docs.nvidia.com/nvpl/latest/release_notes.html) | Requires glibc 2.28+. |
| `cudaPackages.mathdx`: 26.06.1 -> 26.10.0 | [MathDx](https://docs.nvidia.com/cuda/mathdx/release_notes.html) | 26.x still requires CUDA 13.0+, so CUDA 12 sets keep 25.06.1. A new, non-executable helper script in the cuBLASDx examples has a `#!/usr/bin/env python3` shebang that patchShebangs skips and the FHS reference check rejects; it is run as `python3 suggest_tile.py`, so the shebang is dropped. |

Every package set pins the same cuBLASMp, cuDSS, nvJPEG2000, nvTIFF and NVPL releases, and every CUDA 13 set the same MathDx release, as before.

cuBLAS pins follow the rule from #574103 (a set pins a standalone release only when it is a newer patch release of its CUDA release's cuBLAS). 12.9.3 and 13.1.2 are the first standalone releases newer than the cuBLAS of CUDA 12.9 and 13.0. CUDA 12.6 and 13.1 still have none, and 12.8.5 and 13.8.2 (CUDA 12.8 and 13.4) are still the newest.

## Testing

Evaluation: `libcublas`, `libcublasmp`, `libcusolvermp`, `libcudss`, `libnvjpeg_2k`, `libnvtiff`, `nvimgcodec`, `mathdx`, `mathdx.gpuCheck` and the `nvpl_*` packages for `cudaPackages`, `cudaPackages_12`, `cudaPackages_13` and every `cudaPackages_<major>_<minor>` set, on x86_64-linux and aarch64-linux (`cudaCapabilities = [ "8.9" ]`) and on aarch64 Jetson (`[ "8.7" ]`). Which of those fail to evaluate is the same as on master (`nvpl_*` on x86_64-linux; on Jetson, the packages master already rejects).

Built on x86_64-linux with `cudaSupport = true; cudaCapabilities = [ "8.9" ]`:
- `libcublasmp`, `libcusolvermp`, `libcudss`, `libnvjpeg_2k` and `libnvtiff` for all eight sets.
- `libcublas` and `saxpy` for `cudaPackages_12_9`, `_13_0`, `_13_2` and `_13_3`. The standalone `libcublas.so` and `libcublasLt.so` export the same symbols as the versions they replace (747/181 for 12.9, 757/185 for 13.0, 757/187 for 13.2, 757/223 for 13.3).
- `libcudss` links against NVRTC: `libcudss.so.1` needs `libnvrtc.so.12`/`.13` and has `cuda_nvrtc` in its runpath, and the static CMake target lists the cuBLAS and NVRTC directories. Without `cuda_nvrtc`, the CUDA 12.6 build fails (`auto-patchelf could not satisfy dependency libnvrtc.so.12`).
- `mathdx` for `cudaPackages_13_0` to `_13_4`, and `mathdx.gpuCheck` for each, which built and ran NVIDIA's cuBLASDx (GEMM and TRSM), cuFFTDx, cuRANDDx and cuSolverDx examples on a GPU.
- `nvimgcodec` (nvJPEG2000 and nvTIFF) for `cudaPackages_12_9` and `_13_0` to `_13_4`. For `_12_6` and `_12_8`, it fails as on master (`nvtx3/nvtx3.hpp: No such file or directory`).
- `cudaPackages_<x>.tests.cuda-library-samples.cublas` fail as on master: the cuBLAS samples compile and link for CUDA 13, then the derivation fails in its installPhase (no `install` target); with CUDA 12.9, nvcc rejects GCC 14's headers.
- `python3Packages.emerge`, the only in-tree consumer of `libcudss` (through nvmath-python, with the default CUDA 13.4 set). Its `first-simulation` test fails as on master: cuda-pathfinder finds neither `libcudss.so.1` nor `libcudss.so.0`, so running emerge with cuDSS 1.0 is untested.
- The CI formatting check (`ci.fmt.check`).

Not built: NVPL (linux-sbsa only; I only built on x86_64-linux). The NVPL 26.10 archives match the manifest's hashes, and their CMake configs still contain the lines the packages patch. Nothing was built on aarch64-linux, and darwin is not applicable.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581112
base-commit: 9a34208e1dfe2a08319cb37243999d245c6b8bbe
