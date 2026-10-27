From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rocmPackages_10: init
Date: Tue, 27 Oct 2026 04:25:22 +0000
Message-ID: <579514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579514
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part 1/14. Part of splitting #573885 (`rocmPackages: 7.2.4 -> 10.1`) into smaller PRs, as asked in its review.

- **Adds to `rocmPackages_10`:** the empty `rocmPackages_10` scope (`rocm-modules/10/default.nix`)
- **Target:** `master`. No existing derivation changes: `rocmPackages_10` is not recursed into

### How to review
- One prep commit at the bottom; it drops out once #579510 merges:
  - `rocmPackages.rocmUpdateScript: take maxMajor and tagPrefixes` (#579510)
- Then `rocmPackages_10: init`

### Notes
- The scope follows `rocm-modules/default.nix` (same structure and aliases); each later PR adds its packages
- `rocmPackages_10` is deliberately not in `recurseIntoAttrs`, so Hydra doesn't build it until the switch (#579527)

### Testing
- `rocmPackages_10` evaluates: 0 derivations, 0 failures
- nixpkgs-review: no rebuilds in the default package set
- Hardware smoke tests: see #579527

### Series
Preparatory PRs, each against `master`: #579509, #579510, #579511, #579512, #579513.

| Part | PR | Contents | Base |
|---:|---|---|---|
| **▶ 1** | **#579514** | **rocmPackages_10: init** (this PR) | **`master`** |
| 2 | #579515 | llvm (LLVM 24) | #579514 |
| 3 | #579516 | runtime | #579515 |
| 4 | #579517 | profiling and debugging tools, RCCL | #579516 |
| 5 | #579518 | rocPRIM, rocRAND, rocFFT | #579517 |
| 6 | #579519 | hipBLASLt | #579518 |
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579514
base-commit: 42dd2cc57dfd657762acf172013e5af63cdedae7
