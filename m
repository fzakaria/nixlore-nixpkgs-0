From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] torch-tensorrt, python3Packages.torch-tensorrt: init at 2.14.0
Date: Fri, 23 Oct 2026 01:39:21 +0000
Message-ID: <577614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577614
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Torch-TensorRT](https://docs.pytorch.org/TensorRT/) [v2.14.0](https://github.com/pytorch/TensorRT/releases/tag/v2.14.0) (for torch 2.14) with its C++ runtime, and its dependency [dllist](https://github.com/WardBrian/dllist) 2.0.0.

- **C++ and Python, as `onnx` does.** `torch-tensorrt` builds libtorchtrt (TorchScript frontend), libtorchtrt_runtime (C++ runtime), libtorchtrt_plugins and `torchtrtc` with CMake against `python3Packages.torch` (`torch.cxxdev`), then builds the wheel into `dist`. `python3Packages.torch-tensorrt` installs that wheel and links its `lib`, `bin` and `include` to the C++ package. `ENABLED_FEATURES.torch_tensorrt_runtime` and `torchscript_frontend` are now True.
- **CMake, not Bazel.** Upstream's Bazel build uses the installed torch, but downloads TensorRT and its Bazel module dependencies. Its CMake build doesn't build 2.14.0: it uses C++17, which torch's headers reject; it lacks `RuntimeSettings.cpp` and `TRTRuntimeConfig.cpp`, so `torchtrtc` fails to link; and it lacks `TRT_HAS_IRUNTIME_CONFIG`, three TorchScript converters and the plugins in libtorchtrt. Upstream main still has these gaps. The fix is a vendored `git format-patch`. It isn't submitted upstream: upstream's CI builds the libraries only with Bazel and never runs the top-level CMake build, so the patch is checked here at each release.
- **The extension's `TRTEngine` matches libtorchtrt's.** setup.py compiles `torch_tensorrt._C` without `TRT_HAS_IRUNTIME_CONFIG` and `USE_C10D_NCCL`, which libtorchtrt is compiled with and which add members to `TRTEngine`, so `_C` allocated 1656 bytes (1664 on aarch64) for the 1672-byte (1680) `TRTEngine` that libtorchtrt's constructor writes, and the TorchScript backend API (`torch._C._jit_to_backend("tensorrt", ...)`) corrupted the heap and glibc aborted. A vendored `git format-patch` backport to 2.14.0 of pytorch/TensorRT#4940 (not merged) declares those members in every build, so both now allocate 1672 (1680) bytes. Upstream's wheels have the same mismatch.
- **TensorRT** is cudaPackages' default (11.4.0.106) for both the C++ libraries and `python3Packages.tensorrt`. Upstream pins 11.1, but the GPU tests below pass on 11.4. The closure has one TensorRT, and `torch_tensorrt._version.__tensorrt_version__` records 11.4.0.106; the substitution fails if upstream's pin changes.
- **pytorch/TensorRT#4504** (merged after 2.14.0) is fetched, so `import torch_tensorrt` works without a GPU.
- **`meta.problems.broken`** is set unless torch has CUDA and the matching minor version. Trade-off: `allowBroken` doesn't override it, but the error prints the override that does (`problems.handlers.torch-tensorrt.broken = "warn"`).
- **Left out:** the `executorch` extra, since it needs executorch `>=1.4.1,<1.5` and nixpkgs has 1.5.0.
- **Update script:** `nix-update-script` on `torch-tensorrt`, with `--use-github-releases` and a version regex from torch's minor version.

Tested at the PR merged into master 474bc4c4, on x86_64-linux (`cudaCapabilities = [ "8.9" ]`, RTX 4090) and aarch64-linux (`[ "12.1" ]`, GB10):
- **Builds:** `torch-tensorrt`, `python3Packages.torch-tensorrt` and dllist. Without a GPU, the checkPhase runs upstream's `test_libtorchtrt_linkage.py`: libtorchtrt loads with `RTLD_NOW` (2 passed).
- **`passthru.gpuChecks`** runs the single-GPU, offline suites of upstream's `tests/ci/suites.py` in 16 pytest derivations, each under 10 minutes; `gpuCheck` builds them and `models`. All pass: 3115 passed and 75 skipped, with the same counts and skips on both platforms. On aarch64-linux the GPU checks ran outside the sandbox, from each check's `nix print-dev-env`; in an earlier run there, `models` hung once in a CUDA device-to-host copy and passed when re-run.
  - **Split:** runtime runs all of `runtime/` (upstream's dynamo-runtime-full, which contains its smoke and L1 runtime suites) and partitioning runs upstream's two partitioning suites. hlo is split in two (attention separately) and the converters into five shards by file name. plugins-automatic runs all of `automatic_plugin/` except FlashInfer, which is more than upstream's three files. ts-api skips `test_ts_backend.py` and `test_embed_engines.py`, which load pretrained VGG-16, AlexNet, ResNet-50 and EfficientNet-B0.
  - **Per suite:** ts-api 38 (+1 skipped), ts-integrations 2, py-core 29, backend 16, runtime 165 (+67), hlo 189 + 130, lowering 332, partitioning 24, kernels 48, plugins-automatic 7 (+1), and converters 2135 (+6) in five shards.
  - **Newly running:** the 30 runtime tests that the Python-only build skipped now pass, as do the torchvision and transformers tests, upstream's TorchScript API tests, and its TorchScript backend API test (`test_to_backend_api.py`), which the vendored patch re-enables (the Python package runs the tests from the patched source).
  - **Skips:** 58 need TensorRT-RTX, 5 need two GPUs, 4 need TensorRT's Windows libraries, and 6 are skipped unconditionally upstream. One needs pip's `tensorrt_bindings` module and one tests the Python runtime only.
- **`gpuChecks.models`** checks the package it belongs to. Every path must match eager; what else each one checks:
  - A torchvision ResNet-18 compiled with dynamo, saved and loaded as an ExportedProgram and as TorchScript, compiled with the TorchScript frontend and with `torchtrtc`; and `einsum` and `bitwise_not` compiled with the TorchScript frontend alone (no fallback): the module's TensorRT engines (one in each) each run once through the C++ runtime's `tensorrt::execute_engine` op, as the profiler records.
  - A transformers GPT-2 compiled with `torch.compile`: at least one engine runs through that op.
  - The ResNet-18 through the TorchScript backend API, and a `torchtrtrun` worker that compiles a linear layer: outputs only (and the worker's rank environment).
  - Two controls without engines must fail the engine check: dynamo with `min_block_size=10**6`, and an uncompiled trace.
- **Controls, outside the PR:** without the vendored patch, `_C` allocates 16 bytes less than libtorchtrt's constructor writes, and both `models` and upstream's `test_to_backend_api.py` abort in glibc on both platforms. Without the bitwise and einsum converters, `models` fails at `aten::einsum`, and without only the bitwise one, at `aten::bitwise_not`.
- **Evaluation:** x86_64-linux and aarch64-linux, with and without CUDA. Without CUDA it fails with the problem message.
- **Update scripts** (`update.nix`, at 2445aefa; the version, source and update script haven't changed since): dllist 1.2.0 → 2.0.0 and torch-tensorrt 2.13.0 → 2.14.0 restore the committed hashes. Neither changes anything at the current version.

Not tested or not working:
- **GPT-2 export fails.** Exporting a GPT-2 (`ir="dynamo"`) fails in TensorRT 11.4's builder with a Myelin internal error, so `models` uses `torch.compile` for it. I didn't try TensorRT 11.1.
- **Not run:** upstream's model, LLM and `ts-models` suites, which download models; the distributed suite, which needs two GPUs; the ExecuTorch suite, which needs executorch 1.4; the FlashInfer plugin test, which needs FlashInfer; upstream's C++ tests, which build with Bazel; nixpkgs-review.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577614
base-commit: f12bf47a10464dd88017decedd230f24d3b98961
