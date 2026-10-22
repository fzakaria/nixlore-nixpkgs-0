From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.torch-tensorrt: init at 2.13.0; python3Packages.dllist: init at 2.0.0
Date: Thu, 22 Oct 2026 06:14:25 +0000
Message-ID: <577199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577199
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Torch-TensorRT and its missing dependency:

- `python3Packages.dllist`: init at 2.0.0 (BSD-3-Clause, from GitHub).
- `python3Packages.torch-tensorrt`: init at 2.13.0, matching Nixpkgs' torch 2.13.

**Things to review:**
- **Python-only build (`PYTHON_ONLY=1`).** It provides the dynamo and `torch.compile` frontends with the Python runtime.
  - There is no C++ runtime and no TorchScript frontend. Compiled modules can't be serialized through TorchScript or the C++ ops, or run from C++.
  - A full build needs Bazel 8.4.2 plus network fetches (ExecuTorch, `http_archive`s).
  - The CMake build upstream ships is stale. Its `core/runtime/CMakeLists.txt` lacks `RuntimeSettings.cpp` and `TRTRuntimeConfig.cpp`.
- **Version pins: `CI_PIPELINE_ID=nixpkgs` drops them.** That's the switch NVIDIA's NGC builds use. It leaves torch and tensorrt out of the wheel's requirements, instead of pinning `tensorrt>=11.0,<11.1` and requiring the `tensorrt-cu13*` wheels, which Nixpkgs doesn't have.
  - It is a CI variable, used here as a hack. The alternative is `pythonRelaxDeps`/`pythonRemoveDeps` plus handling for the CUDA 12 wheel names.
  - TensorRT 11.4 instead of 11.0 is backed by the GPU tests below.
- **`RELEASE=1` and `BUILD_VERSION`** give a clean version. `CU_VERSION` and an edit to `dev_dep_versions.yml` record CUDA 13.4 and TRT 11.4.0.106 in `_version.py`.
- **Build-system requirements:** `cffi`, `ninja` and the `pybind11==2.6.2` pin are dropped from `pyproject.toml`. Only the C++ extension needs them.
- **Upstream fix backported:** every release calls `torch.cuda.get_device_capability()` on import, so `import torch_tensorrt` fails without a GPU. This fetches the upstream fix (pytorch/TensorRT#4504, commit 1caa73d0, only on main).
- **`meta.broken`** is set when torch isn't built with CUDA or its minor version doesn't match.
- **Bumping:** NixOS/nixpkgs#559522 bumps torch to 2.14.1, which pairs with v2.14.0. That release pins TRT 11.1.

**Testing:**
- **Base:** the commits were developed on `e0084d6d` and rebased onto current master. Only evaluation was rechecked after the rebase (x86_64-linux, `cudaSupport`).
- **dllist:** built; 1 test passed, 3 skipped (macOS, Windows, and a test needing an extension that isn't built).
- **torch-tensorrt 2.13.0 with Nixpkgs' torch 2.13.0** (torch from cache.nixos-cuda.org):
  - built on x86_64; the import check passes;
  - `passthru.gpuCheck` on an RTX 4090: **101 passed, 82 skipped**. It runs `tests/py/dynamo/{backend,runtime}`, which compile models with `torch.compile` / `ir="dynamo"` and compare outputs.
- **The same expression with `src` overridden** to the `release/ngc/26.09` branch (2.14.0a0), against a torch 2.14.0a0 build: **145 passed, 87 skipped**.
- **Not tested:** why individual tests skip (probably the C++ runtime and TRT-LLM paths), the `kernels` extra, and aarch64.

**AI disclosure:** these commits and this description were produced with Claude Code (Claude Opus 5.5), as each commit's `Assisted-by:` trailer says. This is a draft. It will be reviewed in full before it is marked ready.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577199
base-commit: 29d404ca103d4b4f9ab68f19f55334cb21a00fdd
