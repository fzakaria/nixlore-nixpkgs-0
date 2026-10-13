From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.tensorrt: 11.3.0 -> 11.4.0
Date: Tue, 13 Oct 2026 16:34:42 +0000
Message-ID: <573654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573654
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates TensorRT from 11.3.0 to [11.4.0](https://docs.nvidia.com/deeplearning/tensorrt/latest/getting-started/release-notes-11/11.4.0.html) (11.4.0.106, released 2026-10-09) everywhere 11.3.0 was used.

- **Archives:** 11.4.0 ships the same Linux archives as 11.3.0: linux-x86_64 for CUDA 12.9 and 13.4, and linux-sbsa for CUDA 13.4. The manifest entries were made with `_cuda/manifests/tensorrt/helper.bash`, and the SBSA archive follows the same naming convention as before.
- **Packaging:** the SBSA archive still ships `libnvdla_compiler.so`, but unlike 11.3.0's it no longer links against the L4T-only `libnvos.so` (it needs only glibc). No remaining TensorRT 11 release needs `libnvos.so` (11.1.0 doesn't ship `libnvdla_compiler.so`), so it's dropped from `autoPatchelfIgnoreMissingDeps`; 11.4.0 (CUDA 13.0 and 13.4, aarch64) and 11.1.0 (Jetson Thor) still build. The archive also adds `TensorRT-EnterpriseConfigVersion.cmake`, which is installed with the rest of the CMake package configuration.
- **Unchanged selections:** Jetson devices and linux-sbsa with CUDA 12 stay on TensorRT 10.x and 11.1.0.
- **Samples:** `tensorrt-samples` gets the `v11.4` tag. The release has no sample data, so it keeps using the 11.0 data, as 11.1 through 11.3 did.
- The unused 11.3.0 manifest is removed.

## Packages that use TensorRT

Every in-tree consumer already moved to TensorRT 11 with the 10.16.1 -> 11.3.0 update, so this is a minor version within the same major.

| Consumer | Version-dependent? | With 11.4 |
|---|---|---|
| `cudaPackages.tensorrt-samples` | per-version source table (`11.4.0` added here) | builds; all 13 GPU tests pass (see below) |
| `python3Packages.tensorrt` | `disabled` by Python version; picks the wheel by Python tag | the 11.4 archives ship cp314 wheels for aarch64 and x86_64; builds on both. On a GB10 it parsed a small ONNX model (MatMul, Add, Relu) with `OnnxParser`, built and ran an engine, and matched NumPy (max abs error 0.0055255889892578125). The same check passes on an RTX 4090 with the CUDA 13.4 and 12.9 builds (max abs error 0.005526542663574219 and 0.005527496337890625) |
| `onnxruntime`, `python3Packages.onnxruntime` (TensorRT execution provider, on by default with `cudaSupport`) | no | builds on both, linking `libnvinfer.so.11`. On aarch64 with `cudaCapabilities = [ "12.1a" ]`, the CUDA provider (which the TensorRT provider needs) can't be loaded because three `onnxruntime::llm::kernels::cutlass_kernels::MoeGemmRunner<…>::getConfigs` symbols are undefined, so sessions fall back to CPU. Master with 11.3.0 has the same three undefined symbols, so this isn't caused by this PR. The x86_64 build for 8.9 has none: on an RTX 4090, a session requesting the TensorRT provider runs on `TensorrtExecutionProvider` with `libnvinfer.so.11.4.0` loaded, and matches NumPy |
| `katagoTensorRT` (x86_64 only) | only a CMake patch for TensorRT version detection | fails to compile: `trtbackend.cpp` calls `ILayer::setPrecision` and `ITensor::setType`, removed in TensorRT 11. Master with 11.3.0 fails the same way, so it has been broken since the 11.3.0 update. Not caused by this PR |
| `cudaPackages.tests.onnx-tensorrt.{short,long}` | n/a | doesn't evaluate on master either: needs an `onnx-tensorrt` package that doesn't exist |

TensorFlow's `tf2tensorrt` and `model-hosting-container-standards` only mention TensorRT; neither links it.

## Things done

- Built on platform:
  - [x] x86_64-linux (`config.cudaSupport = true; config.cudaCapabilities = [ "8.9" ];`: `tensorrt` and `tensorrt-samples` for `cudaPackages_12_9` and `cudaPackages_13_4`; `python3Packages.tensorrt`, `onnxruntime` and `python3Packages.onnxruntime`)
  - [x] aarch64-linux (`config.cudaSupport = true; config.cudaCapabilities = [ "12.1a" ];`: `tensorrt` and `tensorrt-samples` for `cudaPackages_13_0` and `cudaPackages_13_4`; `python3Packages.tensorrt`, `onnxruntime` and `python3Packages.onnxruntime`)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`: all 13 `tensorrt-samples.passthru.tests` (`sample_onnx_mnist` in fp32/fp16/bf16/int8, `sample_dynamic_reshape` in fp32/fp16/bf16, `sample_non_zero_plugin` in three variants, `sample_io_formats`, `sample_named_dimensions` and `sample_editable_timing_cache`) pass with both `cudaPackages_13_0` and `cudaPackages_13_4`. Built with `nix build --option sandbox false` on a GB10 (SM 12.1, Ubuntu, driver 615.71.09) whose `system-features` include `cuda`. The host isn't NixOS, so I copied its driver libraries into `/run/opengl-driver/lib`, with `RUNPATH=$ORIGIN` as the NixOS driver package has. Re-run on the revision before the latest rebase (after dropping `libnvos.so` from `autoPatchelfIgnoreMissingDeps`): 13/13 pass with each, with CUDA 13.4.2.
    On x86_64, after rebasing onto master (so CUDA 13.4.3), all 13 also pass with both `cudaPackages_12_9` and `cudaPackages_13_4` on an RTX 4090 (SM 8.9, NixOS, driver 615.71.09), built inside the sandbox with the GPU mounted by `nix-required-mounts`.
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

This change and PR description were prepared with Claude Code (Claude Opus 5.5).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/573654
base-commit: 2ebb5e07650b0d0cc7bcbe22f4fc4b561572b87f
