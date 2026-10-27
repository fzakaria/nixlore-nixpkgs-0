From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/67] rocmPackages_10: add remaining packages
Date: Tue, 27 Oct 2026 04:26:01 +0000
Message-ID: <579526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579526
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part 13/14. Part of splitting #573885 (`rocmPackages: 7.2.4 -> 10.1`) into smaller PRs, as asked in its review.

- **Adds to `rocmPackages_10`:** `hipfile` (new); shared unchanged: `aotriton`, `hiprt`, `rocm-tests`
- **Target:** `master`. No existing derivation changes: `rocmPackages_10` is not recursed into
- **Depends on #579525.** GitHub also shows the earlier parts' commits; only the last 2 commits (after `1cffc68adffe`) are new here

### How to review
- `rocmPackages_10: share aotriton, hiprt, rocm-tests with rocmPackages` (adds `meta`)
- `rocmPackages_10.hipfile: init at 10.1`: a plain init, the build flags are explained in the commit message

### Notes
- `rocmPackages_10` is complete after this PR
- `hipfile` is new in ROCm 10.1: direct-to-GPU file I/O, the counterpart of cuFile
- torch 2.14 requires it with ROCm 7.14 and later (#579527 adds it to torch)
- It has device code, so it takes the GPU target list and arch suffix
- Not in #573885: torch 2.14 landed after it

### Testing
- `rocmPackages_10` evaluates: 72 derivations, 0 failures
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
| 10 | #579523 | rocMLIR | #579522 |
| 11 | #579524 | MIOpen | #579523 |
| 12 | #579525 | MIGraphX, RPP, MIVisionX | #579524 |
| **▶ 13** | **#579526** | **remaining packages** (this PR) | **#579525** |
| 14 | #579527 | rocmPackages: 7.2.4 -> 10.1 (the switch) | #579526 |

---
🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579526
base-commit: 42dd2cc57dfd657762acf172013e5af63cdedae7
