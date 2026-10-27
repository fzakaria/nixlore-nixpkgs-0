From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] rocmPackages_10: add runtime
Date: Tue, 27 Oct 2026 04:25:28 +0000
Message-ID: <579516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579516
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part 3/14. Part of splitting #573885 (`rocmPackages: 7.2.4 -> 10.1`) into smaller PRs, as asked in its review.

- **Adds to `rocmPackages_10`:** `rocm-core`, `rocm-cmake`, `rocprofiler-register`, `rocm-runtime`, `rocm-comgr`, `rocminfo`, `amdsmi`, `rocm-smi`, `hip-common`, `roctracer`, `clr`, `hipify`, `half`, `openmpi`; shared unchanged: `hipcc`, `rocm-docs-core`
- **Target:** `master`. No existing derivation changes: `rocmPackages_10` is not recursed into
- **Depends on #579515.** GitHub also shows the earlier parts' commits; only the last 15 commits (after `a686ab5daac8`) are new here

### How to review
- First commit: copies the 7.2.4 expressions unchanged into `rocm-modules/10/`
- Then one commit per package: the 10.1 changes, with the reasons in the commit message

### Notes
- `roctracer` is here because `clr` depends on it
- amdsmi no longer needs the drm patch (builds against libdrm 2.4.134) and pins esmi to the commit amdsmi pins
- amdsmi is linked with `-Bsymbolic-functions` (found by the hardware smoke test):
  - without it, `torch.cuda.device_count()` returned 0 on every ROCm GPU
  - `libamd_smi.so` calls its own `rsmi_init` through the PLT; once `import torch` loads `librocm_smi64`, that call binds to rocm_smi's copy and amdsmi finds no devices
  - bisected with `ctypes` preloads: only `librocm_smi64` loaded `RTLD_GLOBAL` breaks it
  - upstream already links its Python library this way for the same clash (TheRock issue 3487)

### Testing
- `rocmPackages_10` evaluates: 24 derivations, 0 failures
- Built on x86_64-linux with the default GPU targets
- nixpkgs-review: no rebuilds in the default package set
- Hardware smoke tests: see #579527

### Series
Preparatory PRs, each against `master`: #579509, #579510, #579511, #579512, #579513.

| Part | PR | Contents | Base |
|---:|---|---|---|
| 1 | #579514 | rocmPackages_10: init | `master` |
| 2 | #579515 | llvm (LLVM 24) | #579514 |
| **▶ 3** | **#579516** | **runtime** (this PR) | **#579515** |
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579516
base-commit: 42dd2cc57dfd657762acf172013e5af63cdedae7
