From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/32] rocmPackages_10: add profiling and debugging tools, RCCL
Date: Tue, 27 Oct 2026 04:25:31 +0000
Message-ID: <579517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579517
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part 4/14. Part of splitting #573885 (`rocmPackages: 7.2.4 -> 10.1`) into smaller PRs, as asked in its review.

- **Adds to `rocmPackages_10`:** `aqlprofile`, `rocprof-trace-decoder`, `rocdbgapi`, `rocgdb`, `rocr-debug-agent`, `rocprofiler`, `rdc`, `rccl`, `rocprofiler-sdk`, `rocshmem`; shared unchanged: `rocprof-compute-viewer`, `mscclpp`
- **Target:** `master`. No existing derivation changes: `rocmPackages_10` is not recursed into
- **Depends on #579516.** GitHub also shows the earlier parts' commits; only the last 12 commits (after `3997baabe147`) are new here

### How to review
- First commit: copies the 7.2.4 expressions unchanged into `rocm-modules/10/`
- Then one commit per package: the 10.1 changes, with the reasons in the commit message

### Notes
- RCCL is here because `rocprofiler-sdk` depends on it; it drops `ENABLE_MSCCL_KERNEL` (removed in 10.x)
- rocprofiler-sdk drops the 0009 glog patch (10.1 logs through Abseil)
- rocprofiler-sdk adds `ompt-explicit-tool.patch`, which fixes an `import torch` hang:
  - `ompt_start_tool` now declines unless a tool was asked for (`ROCP_TOOL_LIBRARIES`, which `rocprofv3` sets, or `rocprofiler_force_configure`)
  - without it: libomp init → the SDK dlopens `libtorch_cpu.so` while it is still loading → OpenBLAS re-enters OpenMP init and spins on its lock
  - tools found by symbol still register when HIP starts; they only miss OMPT callbacks
  - replaces the torch `OMP_TOOL` workaround in #573885
  - AMD's own fix for the same deadlock, rocm-systems PR 7789, is still open (it moves `ompt_start_tool` into `rocprofv3`); this patch can go once it lands

### Testing
- `rocmPackages_10` evaluates: 36 derivations, 0 failures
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
| **▶ 4** | **#579517** | **profiling and debugging tools, RCCL** (this PR) | **#579516** |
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579517
base-commit: 42dd2cc57dfd657762acf172013e5af63cdedae7
