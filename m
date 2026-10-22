From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.{onnx-graphsurgeon,polygraphy,cppimport,nvidia-modelopt}: init
Date: Thu, 22 Oct 2026 06:14:23 +0000
Message-ID: <577198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577198
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds NVIDIA Model Optimizer and the TensorRT tools it uses:

- `python3Packages.onnx-graphsurgeon`: init at 0.6.2, from NVIDIA/TensorRT `tools/onnx-graphsurgeon` (PyPI stops at 0.6.1: https://github.com/NVIDIA/TensorRT/issues/4895).
- `python3Packages.polygraphy`: init at 0.53.6, from NVIDIA/TensorRT `tools/Polygraphy`. TensorRT 11.3 removed its `setup.py` (https://github.com/NVIDIA/TensorRT/issues/4894), so this vendors the `pyproject.toml` commit of https://github.com/NVIDIA/TensorRT/pull/4896 (open).
- `python3Packages.cppimport`: init at 26.04.17; modelopt's ONNX INT4 quantization imports it.
- `python3Packages.nvidia-modelopt`: init at 0.47.0, from the GitHub tag (PyPI only has wheels).

onnx-graphsurgeon and polygraphy build from `cudaPackages.tensorrt-samples.src`, the TensorRT OSS release of `cudaPackages.tensorrt` (v11.4), so Nixpkgs fetches that tree once.

Update scripts:
- onnx-graphsurgeon and polygraphy are versioned separately from TensorRT. Their update scripts set `version` to the tool's `__version__` in that source, so a TensorRT update should run them in the same change.
- nvidia-modelopt runs nix-update with `--use-github-releases`, because the default releases feed also lists upstream's `0.48.0dev` tag as a stable version.
- cppimport uses buildPythonPackage's default, nix-update.

For review:
- Where cudaPackages selects an older TensorRT, the source doesn't match `version`. With Jetson capabilities, for example, it selects TensorRT 11.1, whose tools are 0.6.1 and 0.49.27, so their builds would fail, at the latest in `pythonMetadataCheckPhase` (not built).
- The shared tree is 271 MB; the two sparse checkouts it replaces were 13 MB together.
- modelopt's INT4 extension is prebuilt in `postFixup`, because stripping would invalidate cppimport's checksum.
- `torch-geometric` is a check input, so the PyTorch Geometric plugin tests run.
- modelopt JIT-compiles its CUDA quantization kernels at run time with `torch.utils.cpp_extension`, so users need a CUDA toolkit (nvcc and the CUDA runtime headers) and a C++ compiler and ninja available. Without them, integer and FP8 fake quantization fall back to PyTorch, but MX quantization raises; so does NVFP4, unless Triton is available and the GPU's compute capability is at least 8.9, in which case it uses a Triton kernel instead.
- Left out of the extras: `wonderwords` (not packaged), `cupy-cuda12x` (optional; INT4 quantization falls back to NumPy) and `mlflow`.
- On aarch64-linux, 6 polygraphy tests and 5 nvidia-modelopt tests are deselected. Each converts a tensor to or from float16 on the CPU, which fails in the build sandbox with `RuntimeError: Failed to initialize cpuinfo!`: the sandbox has no `/sys` at all (checked on an aarch64-linux builder), the cause torch-cluster and accelerate cite for the same deselects. Outside the sandbox, on a GB10, the 6 polygraphy tests and 4 of the 5 nvidia-modelopt tests pass. `test_chained_modes_preserve_forward_patching_during_quantize` fails there too, differently: oneDNN can't create a float16 convolution.

Testing, at this push merged into master ecbf60a6 (2026-10-28), with Python 3.14:
- x86_64-linux, with and without `cudaSupport` (`cudaCapabilities = [ "8.9" ]`):
  - onnx-graphsurgeon: 287 passed, 1 skipped. polygraphy: 285 passed, 4 skipped. Their wheels are byte-identical to those built from the sparse checkouts.
  - nvidia-modelopt: 1530 passed, 17 skipped. Its `gpuCheck`: 180 passed, 30 skipped on an RTX 4090.
- aarch64-linux, with and without `cudaSupport` (`cudaCapabilities = [ "12.1" ]`):
  - cppimport: 16 passed, 1 skipped. onnx-graphsurgeon: 287 passed, 1 skipped.
  - polygraphy: 279 passed, 4 skipped, 6 deselected. nvidia-modelopt: 1525 passed, 17 skipped, 5 deselected.
  - nvidia-modelopt's `gpuCheck`, run outside the sandbox on a GB10 (the build sandbox there has no GPU): 180 passed, 30 skipped.
- Update scripts, run through `maintainers/scripts/update.nix` on an earlier push (not re-run at this one; the `updateScript`s are unchanged):
  - onnx-graphsurgeon and polygraphy change nothing at the current version, and restore the committed version from a wrong one.
  - cppimport and nvidia-modelopt change nothing at the current version. On an earlier push with the same expressions, they restored the committed version and hash from an older one.
- All four evaluate on x86_64-linux, aarch64-linux and aarch64-darwin, with `allowAliases = false` and `checkMeta = true`. With `cudaSupport`, all four evaluate on the two Linux systems.
- Not tested: builds on aarch64-darwin, Polygraphy's TensorRT tests, builds with Jetson capabilities for onnx-graphsurgeon and polygraphy, and `gpuCheck` in an aarch64-linux build sandbox.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577198
base-commit: 964de16063afbdb3b6df676ee4570e7f308a621e
