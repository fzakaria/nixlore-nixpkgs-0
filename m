From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/43] rocmPackages_10: add hipBLASLt
Date: Tue, 27 Oct 2026 04:25:38 +0000
Message-ID: <579519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579519
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part 6/14. Part of splitting #573885 (`rocmPackages: 7.2.4 -> 10.1`) into smaller PRs, as asked in its review.

- **Adds to `rocmPackages_10`:** `hipblas-common`, `hipblaslt`
- **Target:** `master`. No existing derivation changes: `rocmPackages_10` is not recursed into
- **Depends on #579518.** GitHub also shows the earlier parts' commits; only the last 3 commits (after `a05b61528243`) are new here

### How to review
- First commit: copies the 7.2.4 expressions unchanged into `rocm-modules/10/`
- Then one commit per package: the 10.1 changes, with the reasons in the commit message

### Notes
- Split out on reviewer request
- hipBLASLt 1.4.1 (new dependencies: stinkytofu, amd_smi, nanobind)
- `parallel-buildSourceCodeObjectFile.diff` kept, rebased onto `Toolchain/Component.py` (rocm-libraries PR 1242 is still open)
- New `tensile-memory.patch` bounds memory in the Tensile assembly step: workers capped by `NIX_BUILD_CORES`, interned YAML strings, compact results (adapted from the ROCm 7 Tensile patches)

### Testing
- `rocmPackages_10` evaluates: 45 derivations, 0 failures
- Built on x86_64-linux with the default GPU targets
- nixpkgs-review: no rebuilds in the default package set
- Hardware smoke tests: see #579527

### Series
Preparatory PRs, each against `master`: #579509, #579510, #579511, #579512, #579513.

| Part | PR | Contents | Base |
|---:|---|---|---|
| 1 | #579514 | rocmPackages_10: init | `master` |
| 2 | #579515 | llvm (LLVM 24) | #579514 |
| 3 | #579516 | runtime | #579515 |
| 4 | #579517 | profiling and debugging tools, RCCL | #579516 |
| 5 | #579518 | rocPRIM, rocRAND, rocFFT | #579517 |
| **▶ 6** | **#579519** | **hipBLASLt** (this PR) | **#579518** |
| 7 | #579520 | Tensile and rocBLAS | #579519 |
| 8 | #579521 | sparse, solvers, rocALUTION, rocWMMA, hipfort | #579520 |
| 9 | #579522 | composable_kernel | #579521 |
| 10 | #579523 | rocMLIR | #579522 |
| 11 | #579524 | MIOpen | #579523 |
| 12 | #579525 | MIGraphX, RPP, MIVisionX | #579524 |
| 13 | #579526 | remaining packages | #579525 |
| 14 | #579527 | rocmPackages: 7.2.4 -> 10.1 (the switch) | #579526 |

---
🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579519
base-commit: 42dd2cc57dfd657762acf172013e5af63cdedae7
