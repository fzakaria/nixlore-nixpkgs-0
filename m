From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/78] rocmPackages: 7.2.4 -> 10.1
Date: Tue, 27 Oct 2026 04:26:04 +0000
Message-ID: <579527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579527
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part 14/14. Part of splitting #573885 (`rocmPackages: 7.2.4 -> 10.1`) into smaller PRs, as asked in its review.

- **Switches `rocmPackages` to ROCm 10.1**
- **Target:** `staging` (mass rebuild)
- **Depends on #579526.** GitHub also shows the earlier parts' commits; only the last 11 commits (after `66d5267e15fd`) are new here

### Changes
- `rocmPackages = recurseIntoAttrs rocmPackages_10`
  - `rocmPackages_10` stays a real attribute, so it works with `allowAliases = false`
- Removes the 7.2.4 scope and the 50 package directories that `rocm-modules/10/` replaces
  - Kept, still shared: aotriton, hipcc, hiprt, mivisionx, mscclpp, rocm-docs-core, rocm-tests, rocprof-compute-viewer, `update.nix`
- torch:
  - adds libdrm to the ROCm build inputs and propagates it (ROCm 10's `rocm_smi-config.cmake` needs it)
  - adds `rocmPackages.hipfile`: torch 2.14 requires it with ROCm 7.14 and later; it reaches OpenSplat and torchcodec through `cxxdev`
  - drops the `OMP_TOOL` workaround from #573885 (fixed in rocprofiler-sdk, #579517)
- vllm: adds `hipfile`, because it lists its ROCm inputs itself instead of using torch's `cxxdev`
- ollama: uses the `rocm_v7_2` backend label (there is no ROCm 10 label yet), with a TODO
- Release notes, including the new `rocmPackages.hipfile`
- Carries the prep PRs it needs (#579509, #579511, #579512, #579513); they drop out once merged

### Testing
- After the switch, every `rocmPackages` derivation (default, llvm, gfx906, gfx1102 scopes) is identical to `rocmPackages_10`'s before it
- No file refers to a removed path; the ROCm consumers evaluate with aliases on and off
- Built on x86_64-linux with the default GPU targets, on master `6bd0125b6ffe` (2026-11-22): all 73 `rocmPackages` derivations plus consumers, 142 derivations built from source
  - blender, btop, zluda, adaptivecpp, whisper-cpp, stable-diffusion-cpp, onnxruntime, magma, ctranslate2, ollama, llama-cpp
  - torch 2.15.0 (Python 3.13 and 3.14), torchaudio, torchcodec, xformers, vllm, amd-aiter, bitsandbytes
  - xformers and vllm need the mslk fix from #592609: master's mslk fails with any ROCm torch (it requires the unpackaged flydsl)
- nixpkgs-review (v10, before the rebase onto 2026-11-22 master): 85 packages built, including `torchWithRocm` for Python 3.13 and 3.14; one failure, opensplat (below)

Hardware smoke tests:

| check | gfx1102 (Radeon Pro W7500) | gfx906 (MI50) ¹ |
|---|---|---|
| rocminfo, amd-smi | pass | pass |
| hipcc vector add | pass | pass |
| `import torch`; `torch.cuda.device_count()` = 1 | pass | pass |
| fp32 / fp16 matmul (max rel err) | 9.6e-7 / 4.5e-4 | 5.5e-7 / 4.5e-4 |
| conv2d forward + backward (MIOpen) | pass (≤ 1.6e-6) | pass (≤ 1.6e-5) |
| `torch.profiler` GPU kernels | pass | pass |
| `rocprofv3 --kernel-trace` | 7 kernels | 7 kernels |
| `import vllm` | pass | pass |
| llama.cpp lists ROCm0 | pass | pass |

¹ Run with `ROCR_VISIBLE_DEVICES=0`: that machine also holds a gfx803 card that HIP skips but amdsmi counts.

### Known failure, not from this PR
- `opensplat` has been broken on master in every variant since torch 2.14.1 (2026-10-22)
- OpenSplat 1.1.4 builds as C++17; torch's headers (2.14.1 and later) require C++20
- OpenSplat 1.1.5 fixes it (#553190)
- Its configure step passes with ROCm 10.1; compilation then stops on the C++20 check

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
| 13 | #579526 | remaining packages | #579525 |
| **▶ 14** | **#579527** | **rocmPackages: 7.2.4 -> 10.1 (the switch)** (this PR) | **#579526** |

---
🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579527
base-commit: cf0c33e43eaa6b085252fdb7efeb5585426bd7a2
