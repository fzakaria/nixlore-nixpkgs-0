From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/59] rocmPackages_10: add rocMLIR
Date: Tue, 27 Oct 2026 04:25:51 +0000
Message-ID: <579523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579523
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part 10/14. Part of splitting #573885 (`rocmPackages: 7.2.4 -> 10.1`) into smaller PRs, as asked in its review.

- **Adds to `rocmPackages_10`:** `rocmlir-triton` (new)
- **Target:** `master`. No existing derivation changes: `rocmPackages_10` is not recursed into
- **Depends on #579522.** GitHub also shows the earlier parts' commits; only the last 1 commits (after `0fbdfd42ffe0`) are new here

### How to review
- One commit adds `rocm-modules/10/rocmlir-triton/`, started from the 7.2.4 rocmlir expression; the reasons are in the commit message

### Notes
- Split out on reviewer request
- Packaged at the `release/rocm-rel-10.1` head (`f347064fea12`), the commit MIGraphX's `rocm-10.1` requirements.txt pins
- rocMLIR has no ROCm 10 release, so there is no `rocmlir`: `rocmlir` and `rocmlir-rock` throw with an explanation, and the release notes say so
- MIGraphX uses it; MIOpen doesn't (10.1 builds MIOpen without MLIR, see #579524)

### Testing
- `rocmPackages_10` evaluates: 59 derivations, 0 failures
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
| 6 | #579519 | hipBLASLt | #579518 |
| 7 | #579520 | Tensile and rocBLAS | #579519 |
| 8 | #579521 | sparse, solvers, rocALUTION, rocWMMA, hipfort | #579520 |
| 9 | #579522 | composable_kernel | #579521 |
| **▶ 10** | **#579523** | **rocMLIR** (this PR) | **#579522** |
| 11 | #579524 | MIOpen | #579523 |
| 12 | #579525 | MIGraphX, RPP, MIVisionX | #579524 |
| 13 | #579526 | remaining packages | #579525 |
| 14 | #579527 | rocmPackages: 7.2.4 -> 10.1 (the switch) | #579526 |

---
🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579523
base-commit: 42dd2cc57dfd657762acf172013e5af63cdedae7
