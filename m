From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.nvidia-cutlass-operators: init at 0.3.0; python3Packages.nvidia-matmul-heuristics: init at 0.1.0.27
Date: Mon, 12 Oct 2026 21:30:39 +0000
Message-ID: <573384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573384
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two packages, one commit each:

- `python3Packages.nvidia-matmul-heuristics` 0.1.0.27: GEMM heuristics, the `heuristics` extra of `cutlass.operators`. From the PyPI wheels, with a small CPU test, since they ship none.
- `python3Packages.nvidia-cutlass-operators` 0.3.0: CUTLASS's API for its Python kernels, used by PyTorch Inductor's NVGEMM backend. Built from `operators/` in `cudaPackages.cutlass.src` (4.8.1, #578598).
  - `version` is `__version__`, which is versioned separately from CUTLASS; `passthru.updateScript` sets it from the source.
  - Vendors two open upstream fixes: NVIDIA/cutlass#3768 (import without torch) and NVIDIA/cutlass#3744 (pytest 9, for the plugin `passthru.gpuCheck` loads).
  - Importing it without torch also needed `nvidia-cutlass-dsl` to stop putting `base_dsl` on `sys.path` (#573858). 4.8.1 (#577006) does that.

Testing, rebased on master:
- x86_64-linux: `nvidia-cutlass-operators` 196 passed, 2 skipped, 15 deselected, and `import cutlass.operators` works without torch; `nvidia-matmul-heuristics` 3 passed.
- Both evaluate on x86_64-linux and aarch64-linux, with and without `cudaSupport`, with `allowAliases = false` and `checkMeta = true`.
- Both update scripts change nothing at the current version, and restore it from an older one.
- Before this rebase: `passthru.gpuCheck` on an RTX 4090 and a GB10, 211 passed, 340 skipped, none failed.
- Not tested since the rebase: aarch64-linux builds, GPU tests.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573384
base-commit: 6cebe2d1a634909e6fa855197c700014ea78eb26
