From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.apex: 25.09 -> 26.09
Date: Thu, 22 Oct 2026 06:22:19 +0000
Message-ID: <577202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577202
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `python3Packages.apex` from 25.09 to 26.09. Diff: https://github.com/NVIDIA/apex/compare/25.09...26.09

**Changes:**
- `fix-cuda-capabilities-selection.patch` is dropped. Upstream removed the hard-coded `-gencode` lists (NVIDIA/apex#1918) and the fmha/multihead_attn extensions (NVIDIA/apex#2016). Every extension except `group_norm_v2` now follows `TORCH_CUDA_ARCH_LIST`; `group_norm_v2` still hard-codes sm_90, sm_100 and compute_120, as with 25.09.
- `fix-cudnn-frontend-compat.patch` is replaced by a `substituteInPlace` of the one line it changed: 21 identical `cudnn_frontend::throw_if(...)` calls in three files. The patch had to be regenerated for every reformat of those files; the substitution doesn't, and `--replace-fail` flags it once upstream changes the line.
- The lerp substitution is dropped (fixed upstream in NVIDIA/apex#1985).
- Only the cudnn-frontend submodule remains; its git calls are neutralised.
- cutlass and libcufile are dropped, along with the import checks for the removed multihead_attn and gpu_direct_storage extensions. `tests/L0/run_transformer` is gone with apex.transformer (NVIDIA/apex#1968).
- **Build parallelism is bounded by `NIX_BUILD_CORES`.** Before, `APEX_PARALLEL_BUILD=$NIX_BUILD_CORES` extensions were built at once, each through ninja with `MAX_JOBS` unset (one job per CPU of the machine), with nvcc `--threads 2` on top. On a 32-core builder that reached a load of about 180. Now `NIX_BUILD_CORES / 2` extensions build at once with `MAX_JOBS=2`, and `--threads` is dropped.

**Testing:** rebased onto master (9e05b47e: torch 2.14.1), with `cudaSupport` and `cudaCapabilities = [ "8.9" ]`:
- **Built** on x86_64-linux.
- **`passthru.gpuCheck`** on an RTX 4090: 125 passed, 13 skipped, 2 deselected.
  - Before `expecttest` was added to `nativeCheckInputs`, three test modules failed to collect: `torch.testing._internal.common_utils` needs it. Master's apex lacks it too, so its gpuCheck likely fails the same way.

**AI disclosure:** this commit and this description were produced with Claude Code (Claude Opus 5.5), as the commit's `Assisted-by:` trailer says. I have reviewed it.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577202
base-commit: 2d10bbd97e47ca1c4f8bb8fec4d46537ef14d409
