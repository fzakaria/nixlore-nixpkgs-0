From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.triton-kernels: init at 3.8.0
Date: Thu, 22 Oct 2026 06:22:25 +0000
Message-ID: <577204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577204
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `python3Packages.triton-kernels`: the kernel library in Triton's repository (`python/triton_kernels`). It has matmul with ragged/MoE metadata, top-k, reductions, SwiGLU and MXFP conversion. The NGC PyTorch container ships it next to Triton.

**Things to review:**
- **Version:** it's built from `triton.src`, and its version follows Triton's (set in the wheel with `pyprojectVersionPatchHook`). Upstream's own version has been a static `1.0.0` since it appeared. `updateScript = null`, since it updates with triton.
- **Name:** the `triton-kernels` 0.1.0 on PyPI is an unrelated project.
- **vLLM:** vLLM vendors its own copy (v3.6.0, as `vllm.third_party.triton_kernels`) but prefers an installed `triton_kernels`. vLLM 0.29 imports `matmul_ogs` and `routing`, which newer triton_kernels don't have. So adding this package to an environment with vLLM may break vLLM's gpt-oss MoE path [not tested]. Nothing in Nixpkgs depends on it now.
- The unused `pytest` is removed from the declared dependencies.

**Testing:** rebased onto master (9e05b47e), which has Triton 3.8.0 (#559522, merged) and torch 2.14.1, so this is now triton-kernels 3.8.0. With `cudaSupport` and `cudaCapabilities = [ "8.9" ]`:
- **Built** on x86_64-linux.
- **`passthru.gpuCheck`** on an RTX 4090: 1839 passed, 6908 skipped, 96 deselected, 0 failed.
  - The batched MXFP4 matmul cases are deselected; they hit shared-memory `OutOfResources` on the 4090.
  - `test_distributed` is skipped (it needs several GPUs).
  - `test_topk` and `test_roofline` are skipped because triton is built without proton (`triton.profiler`).

**AI disclosure:** this commit and this description were produced with Claude Code (Claude Opus 5.5), as the commit's `Assisted-by:` trailer says. I have reviewed it.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577204
base-commit: acc2ec71996e90e6e011fa14979b13cdc070ec79
