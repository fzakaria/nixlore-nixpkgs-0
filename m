From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.cuda-tile: 1.4.0 -> 1.7.0
Date: Thu, 22 Oct 2026 06:22:16 +0000
Message-ID: <577201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577201
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `python3Packages.cuda-tile` from 1.4.0 to 1.7.0. Changelog: https://docs.nvidia.com/cuda/cutile-python/generated/release_notes.html

**Changes:**
- The C extension now includes `nvvm.h`, so `libnvvm` is added for the header. It isn't in the runtime closure.
- The `dry_run` substitution is dropped; setup.py no longer passes it.
- The setuptools pin follows build-system (84.0.0), and the tileiras substitution follows the refactored lookup in `_compile.py`. `cuda_tileiras` is still in the runtime closure.
- **Check changes** (for `passthru.gpuCheck`):
  - `experimental/` holds separate packages (task_scheduling, tile_preview, cuda-lang) that aren't installed; it's in `disabledTestPaths`, as upstream's CI ignores it.
  - The MLIR tests need LLVM's `FileCheck` on `PATH`, so `llvm` is in `nativeCheckInputs`.
  - The benchmarks look up tuned configurations by GPU name, which they get from `nvidia-smi` (not in the sandbox). `preCheck` sets `CUDA_TILE_BENCHMARK_GPU_NAME` from torch instead. GPUs without tunings (only the B200 and RTX PRO 6000 have them) fall back to another GPU's configurations.
  - `int64_index` is deselected, as in upstream's CI.
  - Benchmarks that need more than 24 GiB of GPU memory are deselected: the 65536x16384 layer norm and the 2^30-element float32 vector adds. Failed tests keep their tensors alive through their tracebacks, so without this, later benchmarks also ran out of memory.
- GCC 15 fails the build with `-Werror` on an unused variable in `cext/tile_kernel.cpp`, so upstream's own `ALLOW_WARNINGS` option is switched on.

**Testing:** rebased onto master (9e05b47e: torch 2.14.1, triton 3.8.0), with `cudaSupport` and `cudaCapabilities = [ "8.9" ]`:
- **Built** on x86_64-linux.
- **`passthru.gpuCheck`** on an RTX 4090: 9338 passed, 463 skipped, 27 deselected, 6 xfailed, 0 failed.
- **Update script:** the default `nix-update-script` bumps `src` but not the separately pinned `xla` headers, which must match `cmake/FetchXLAHeaders.cmake` of each release; that needs updating by hand.

**AI disclosure:** this commit and this description were produced with Claude Code (Claude Opus 5.5), as the commit's `Assisted-by:` trailer says. I reviewed it.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577201
base-commit: 2d10bbd97e47ca1c4f8bb8fec4d46537ef14d409
