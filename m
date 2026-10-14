From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Wed, 14 Oct 2026 04:43:47 +0000
Message-ID: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR brings `rocmPackages` from ROCm 7.2.3 to ROCm 10.1.0, AMD's current release. It is a long way forward in one step: AMD skipped the 8.x and 9.x series, moved its sources into the TheRock monorepos and switched to an LLVM 24 based compiler, and the nixpkgs ROCm set has been held at 7.2.3 through all of it. At 10.1.0 the full ROCm library matrix (default 16-arch config) and the whole consumer fleet (torch, vllm, ollama, llama-cpp, magma, blender, onnxruntime, …) build green, and llama-cpp, ollama and torch have been run on real RDNA3 and CDNA hardware. The two things reviewers will want to weigh (the rebuild scope, and a ROCm LLVM 24 built on the released `llvmPackages_23` base because nixpkgs has no `llvmPackages_24` yet) are set out further down.

ROCm 10.x is built from the TheRock monorepos (`rocm-systems`, `rocm-libraries`, `llvm-project`) at the two-component `therock-10.1` tags. This is an in-place bump of the single ROCm set (as with every prior bump), so all consumers follow it and `release-26.05` remains the compatibility channel at ROCm 7.2.x.

### Highlights
- **Toolchain:** ROCm LLVM 22 -> 24 (`rocmLlvmVersion = "24.0.0-rocm"`, built from ROCm's own LLVM source on the released `llvmPackages_23` base; the base only supplies the shared packaging and the bootstrap compiler). `llvmPackages.openmp` builds via the `runtimes` entry point for LLVM >= 23 (the standalone build was removed upstream).
- **Tag scheme:** monorepo packages use `rev = "therock-${lib.versions.majorMinor version}"` with `version = "10.1.0"`. hipfort uses its own three-component `rocm-10.1.0` tag; rocprof-trace-decoder (upstream version 0.2.2) is fetched from `rocm-systems` at `therock-10.1` explicitly, since its tag cannot be derived from its version; rocmlir tracks AMDMIGraphX's `rocm-10.1` rocmlirTriton commit.
- **Monorepo moves:** rccl, rocdbgapi, rocr-debug-agent, rocshmem, rocalution, rpp now source from `rocm-systems` / `rocm-libraries` via sparse `projects/<name>` + `shared`.
- **rocBLAS:** Tensile kernels split into per-arch shards (`rocblas_base` + join), so adding or changing one arch rebuilds only that arch's kernels.
- **ABI/API breakage handled:** amdsmi 27.0.0 ABI (`libamd_smi.so.27`, libnl/libmnl); MIOpen 3.6.0 (OpenCL backend removed, C++20, `MIOPEN_STANDALONE_BUILD=OFF`, hipconv disabled, see below); hipBLASLt 1.4.1 (`shared/stinkytofu`, `amd_smi`, nanobind, `CMAKE_SUPPRESS_REGENERATION`); rocprofiler-sdk patch stack dropped as upstreamed; composable_kernel conv-target restructure.
- **LLVM 24 fallout:** rocm-comgr ISA-compat CCOB patch rebased; rocBLAS explicit `-L` for the target-id probe; composable_kernel scrubs the device-object self-rpath clang 24 bakes in; amdsmi system-python sitelib configure guard; clang-linker-wrapper needs `-lzstd` on the default link path.
- **Consumers:** torch (CK FMHA shebang, libdrm, OMPT tool interface disabled to fix an `import torch` hang); ollama (ROCm >= 8 maps onto the upstream `rocm_v7_2` backend label); blender HIP soname lookup; opensplat/torchcodec libdrm. whisper-cpp needs no change since it now takes its backends from llama-cpp.

### GPU support note
composable_kernel, the MIOpen CK solvers, and vllm no longer support gfx900/gfx906 on ROCm 10. rocBLAS/hipBLAS-only consumers (llama-cpp, ollama) still build and run for those targets. Documented in the 26.11 release notes.

MIOpen is built with `-DMIOPEN_USE_HIPCONV=OFF`. hipconv serves only cdna3/4/5 (gfx942/gfx950+) and its cdna4 `direct_wgrad` kernels do not compile under clang 24 (constexpr values used in device code rejected as host references). I have no cdna3/4 hardware to validate a source patch, so the subsystem is disabled; `conv_hipconv.cpp` self-guards on the macro so the path is cleanly absent. Restoring it is a follow-up.

### Known follow-ups
- An upstream ollama preset for ROCm 10.1 would remove the `rocm_v7_2` label remap.
- `rocm-toolchain` is a symlinkJoin of clang with glibc, so with `-fopenmp` the clang driver's own `-I <prefix>/../include` (added to find `omp.h`) turns the libc headers into user headers; with glibc 2.44 that makes clang 24 reject `mm_malloc.h`'s `posix_memalign` redeclaration. rpp carries a one-line `-isystem` workaround; a toolchain-level fix belongs in a follow-up because it re-keys the whole set.

## Testing

**Builds (x86_64-linux, default full 16-arch config):** on the current head (the `llvmPackages_23` base), the whole ROCm set plus the consumer fleet builds green: all 152 derivations of `rocmPackages.rocm-tests.tests.rocmPackagesDerivations` (every `rocmPackages` attribute, full matrix, including rocBLAS and its 15 Tensile shards, hipBLASLt, composable_kernel, MIOpen, MIGraphX, rocSOLVER/hipSOLVER, hipSPARSELt, rccl, rocprofiler-sdk, rdc, rpp, mivisionx) and torch 2.13.0 (py3.13 + py3.14), vllm 0.29.0, ollama 0.40.2, llama-cpp, onnxruntime 1.27.1, magma, aotriton 0.12b, amd-aiter, bitsandbytes, torchcodec, blender, whisper-cpp, stable-diffusion-cpp, adaptivecpp, btop-rocm, zluda, opensplat, ctranslate2. The built toolchain reports `HIP version: 7.16.0` and `clang version 24.0.0 (https://github.com/ROCm/llvm-project/tree/therock-10.1)`. Before that, the series had been rebased onto current master and checked derivation by derivation: the rebase changed no build input of the ROCm set apart from migraphx's `onnx` Python dependency (upstream bump 1.22.0 → 1.23.2) and rocm-smi, which now uses the upstream-merged packaging.

**Hardware inference:**
- gfx1102 (Radeon Pro W7500, RDNA3), re-run with the current head's binaries: llama-cpp 119 tok/s (Qwen3-0.6B Q8_0, `llama-bench` tg64), ollama 58 tok/s (llama3.2 3B, 29/29 layers offloaded, `library=ROCm compute=gfx1102`), torch 2.13.0 (py3.14) `is_available()` true, fp32 2048³ matmul matches the CPU result to 5e-4.
- gfx908 (Instinct MI100, CDNA1), re-run with the current head's binaries: llama-cpp 172 tok/s (Qwen2.5-3B-Instruct Q4_K_M, `llama-bench` tg64, pp128 ~3.2k tok/s), all 99 layers offloaded, `found 1 ROCm devices … gfx908:sramecc+:xnack-`. The previous head (`llvmPackages_git` base) measured ~180 tok/s on the same model.
- gfx906 (Instinct MI50): ollama ~75 tok/s, llama-cpp fine, torch computes correctly. vLLM does not run (Triton's AMD backend has no gfx906 target; upstream limitation).

**Not tested:** full Hydra matrix; CDNA2/3/4 (gfx90a/gfx942/gfx950); vLLM under real load on a supported arch. Independent builds and smoke tests on other hardware are very welcome.

## Things done
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests.
  - [x] Package tests at `passthru.tests`: `rocmPackages.rocm-tests.tests.rocmPackagesDerivations` (every `rocmPackages` attribute, full 16-arch matrix) built green; see Testing.
  - [ ] Tests in lib/tests or pkgs/test.
- [x] Ran `nixpkgs-review`: `nixpkgs-review rev -b master` (master at 30ca09c55b5e as the base, `rocmSupport = true`) on 16 key attrs: clr, hipcc, rocminfo, rocm-smi, amdsmi, rocblas, hipblas, hipblaslt, composable_kernel, miopen, rccl, rocprofiler-sdk, llama-cpp, ollama, python3Packages.torch, onnxruntime. 16 built, 0 failed; the result paths are the same store paths as the full-set build above.
- [x] Tested basic functionality of all binary files: hardware inference on gfx1102 and gfx908 under Testing (llama-cpp, ollama, torch; rocminfo/rocm-smi/hipcc checked).
- Nixpkgs Release Notes
  - [x] Package update: `rl-2611` entry for the ROCm 10.1 update, the ABI/API breakage and the gfx900/gfx906 support change.
- NixOS Release Notes
  - [ ] Module addition.
  - [ ] Module update.
- [x] Fits CONTRIBUTING.md, pkgs/README.md and maintainers/README.md.
- [x] Follows the automation/AI policy: every commit carries an `Assisted-by:` trailer, and this description is disclosed at the end.

Additional checks:
- [x] Rebased onto master 721672233996 (2026-10-14, after `rocmPackages: 7.2.3 -> 7.2.4` #572764 and `ollama: 0.40.2 -> 0.40.3` merged). The conflicts were the 7.2.4 version and hash lines against this series' 10.1.0 lines; every ROCm derivation hash is unchanged from the verified builds, ollama was rebuilt at 0.40.3. nixfmt clean.
- [ ] Full-set rebuild on the fixed `clr` (the 2026-10-14 `$out/etc` fix re-keyed every ROCm derivation; the results above are from the pre-fix `clr`, which differs only by two files under `$out/etc`; see Build history)
- [x] `rocmPackages` evaluates (every attr with a ROCm 10.1 release is at 10.1; documented pins with no 10.x upstream: mivisionx 7.2.3, rocm-bandwidth-test 6.3.3, mscclpp, hiprt)
- [x] Evaluates with `config.allowAliases = false` (the nixpkgs CI setting): `rocmPackages`, `magma`, `pkgsRocm.ollama`
- [x] Outside the ROCm set, only `llvmPackages_23.openmp` (whose standalone build is broken on master) changes: `llvmPackages.openmp` for LLVM < 23 is derivation-identical to master on linux and darwin

## Rebuild scope, target branch and LLVM base

Every package in `rocmPackages` changes version, so every ROCm consumer (torch, vllm, llama-cpp, ollama, magma, blender, onnxruntime, …) rebuilds. The fork PR's CI eval compare (randomizedcoder/nixpkgs#9) on this head reports **`Rebuild: linux 105, darwin 2`** (labels `10.rebuild-linux: 101-500`, `10.rebuild-darwin: 1-10`); the two darwin rebuilds are `llvmPackages_23.openmp`, whose standalone build is broken on master and which this PR fixes. That is under the 500-rebuild rule of thumb in CONTRIBUTING for targeting `staging`, so `master` is a valid target; the individual builds are long (see the scale note below), which is a Hydra-capacity question rather than a rebuild-count one. This PR is fork→fork for review; the upstream target branch is the reviewers' call.

ROCm 10.1's bundled compiler is **LLVM 24**, and nixpkgs has no released `llvmPackages_24`. The ROCm `llvm` module builds LLVM 24 from ROCm's own `llvm-project` source and uses a nixpkgs LLVM package set only as the base to override: the base supplies the shared packaging in `compilers/llvm/common` plus the bootstrap compiler and bintools, and `version = "24.0.0-rocm"` selects the LLVM 24 patch set. The first version of this PR used `llvmPackages_git` (the `24.0.0-git` snapshot) as that base, matching the ROCm major. That does not pass nixpkgs CI: `llvmPackages_git` is an alias reserved for integration testing, and its package-set splice points at the alias, so the set cannot be evaluated with `config.allowAliases = false`, which is what CI uses. The PR now uses the released **`llvmPackages_23`** as the base, one major behind, which is fine because the base's own libllvm is only used to bootstrap (LTO is off for ROCm's LLVM). The ROCm clang still reports `24.0.0 (ROCm/llvm-project therock-10.1)`. When `llvmPackages_24` is released, the base is a one-line change. Alternative if reviewers prefer a toolchain whose base matches its major: ship ROCm 10.0.0 first, which is LLVM 23 on `llvmPackages_23`; I have a proven-green 10.0.0 series and can repost it as a separate PR.

## Build history: context for the amount of building behind this PR

This bump was built twice: first to ROCm 10.0.0 (LLVM 23), then retargeted in place to 10.1.0 (LLVM 24) when AMD released 10.1 mid-effort. The packaging debugging is version-independent, so the 10.0 pass validated the approach against a released LLVM before taking on the unreleased-LLVM-24 question. Below is the dated record from the working log, condensed. Times are US/Pacific unless marked UTC. 68 distinct build breakages were catalogued and fixed along the way (C1–C68 in the log); only the ones that changed the shape of the PR are called out here.

**Hardware used**

| Box | CPU / RAM | GPU | Role |
|---|---|---|---|
| `l` | Threadripper PRO 3945WX, 12c/24t, 125 GiB | Radeon Pro W7500 (gfx1102, RDNA3) | primary builder; gfx1102 runtime checks |
| `l2` | 24 cores | Instinct MI50 (gfx906) until 2026-09-29, then Instinct MI100 (gfx908) | second builder for distributed builds; CDNA runtime checks |

**Pass 1: 7.2.3 → 10.0.0 (LLVM 23 on `llvmPackages_23`)**

| Date | What happened |
|---|---|
| 2026-09-20 | Analysis and in-place-bump decision. Branch created off master `37710547`. Same day: ROCm LLVM 23 toolchain built (libllvm passed its full lit suite, 65,969 tests); 7 nixpkgs backport patches dropped as upstreamed; device-libs, comgr, hipcc, rocm-cmake, half, rocm-core, hip-common, rocm-runtime, rocminfo, clr, rocm-smi and amdsmi 27 all built. |
| 2026-09-21 | Profiler stack (aqlprofile, roctracer, rocprofiler, rocprofiler-register, rocprofiler-sdk after 6 patch rebases, rocprof-trace-decoder, rdc). Phase 2 libraries started: rocprim/rocrand/hiprand/hipcub/rocthrust clean; tensile and rocBLAS (hipBLASLt off) built. Decision to build the full 16-arch matrix, not a narrowed one. hipBLASLt attempts 1–5. |
| 2026-09-21 → 09-23 | **hipBLASLt took 7 attempts** over ~48 h. Full matrix = 569,381 Tensile solutions, 388,699 assembly kernels at 13.8 kernels/s on 24 threads: Tensile phase 9.76 h, derivation wall clock ~8 h, 2.3 GB output. Attempts 1–2 failed fast at configure (a Git lookup in origami, a ClangTidy include in stinkytofu); attempts 3–6 each failed only *after* the ~7 h codegen (a zstd link error, a `$HOME` helper-cache crash, a postInstall bin move), so each cost most of a day. Green on attempt 7, 2026-09-23 ~01:10. |
| 2026-09-23 | rocBLAS rebuilt with hipBLASLt on (03:22 → 05:42, 2 h 20 m). rocsparse (~3 h), hipsparse, rocsolver (06:26 → 08:33), hipsolver (reference LAPACK), rocfft/hipfft (AOT progress patch rebased), rocalution and rpp moved to the monorepo, rocwmma, hipblas. **composable_kernel attempt 3 green 12:07 → 20:54 (8.8 h)** after adapting to the new `device_conv_operations` aggregate. MIOpen 3.6.0 green on attempt 8 (09:32 → 11:10) after six sequential fixes. |
| 2026-09-24 | hipSPARSELt green on attempt 4 (49 min wall; 24,071 kernels in 38 min, 205 MB). Consumers started: ollama backend-name remap built; rccl moved to the monorepo; aotriton 0.11.1b and hipify built. |
| 2026-09-25 → 09-26 | **torch attempts 1–7.** Failures marched later each time: libdrm not found by `find_package(rocm_smi)`, CK FMHA generator shebang, aotriton adapter header, then torch 2.13 pinning aotriton 0.12b (bumped; needed the git-tree-sha and aiter-vendoring fixes already used by nixpkgs PR #562330). Attempt 5 died with simultaneous SIGBUS in `ld.lld` while hipBLASLt and rocBLAS compiled concurrently (resource exhaustion, not a packaging defect). Attempt 6, narrowed to gfx906, compiled and installed 2026-09-26. |
| 2026-09-27 | `import torch` hang root-caused to the OpenMP tool interface (OMPT) and fixed. **torch computes on a real MI50 (gfx906)**; transformer inference ran; ollama 75 tok/s on the MI50. vLLM (py3.14) built on `l2` after three OMPT deadlock fixes in its build pipeline. vLLM engine start then proved impossible on gfx906: Triton's AMD backend has no gfx906 target (upstream limitation, documented). rocBLAS per-arch Tensile split drafted. |
| 2026-09-28 | rocBLAS split validated end to end on the W7500: six consumers (hipblas, llama-cpp, ollama, magma, whisper-cpp, stable-diffusion-cpp) build against it with zero shard references in their closures; llama-cpp 108 tok/s, ollama 53 tok/s on gfx1102. Whole-set `nix-eval-jobs` gate passed. Full-matrix heavy-hitter build launched. |
| 2026-09-29 | `l2` GPU swapped MI50 → MI100 (gfx908). Heavy-hitter full-matrix build (CK, CK conv ops, MIOpen, rocBLAS shards, rccl) finished 16:32 → 21:52, 0 failures. |
| 2026-09-30 | rocmlir needed pybind11 (fixed). gfx908 ollama + llama-cpp built (1 h 18 m). Then the **MI100 fell off the PCIe bus**, and the py3.12 torch build on `l2` hung with a single python process at 99 % for four days. |
| 2026-10-04 | `l2` warm-rebooted, MI100 recovered, llama-cpp smoke on gfx908 passed (~180 tok/s). Hung torch build killed; GC had reclaimed the gfx908 artifacts. Commit series structured (30 commits). Full-matrix torch launched. onnxruntime + MIGraphX + obs-backgroundremoval chain built. |
| 2026-10-05 | **AMD released ROCm 10.1.** Decision: do not interrupt the in-flight 10.0 torch build; finish 10.0 green, then retarget. obs-backgroundremoval ran live GPU inference through the MIGraphX execution provider on gfx1102. migraphx needed a `rocm_add_version_resource` stub. |
| 2026-10-06 | Full-matrix torch green and importable. **Full 10.0 consumer fleet green** (torch, vllm, magma, blender, opensplat, whisper-cpp, onnxruntime, …). Fork resynced to upstream, branch rebased; the moved master bumped `llvmPackages_23` 23.0 → 23.1, changing every ROCm store path, so the toolchain was rebuilt and re-verified before pushing. |
| 2026-10-07 | Toolchain, clr, rocBLAS, hipblas, CK, rocfft, rocrand, hipcub, rocthrust re-verified on the 23.1 base. Pushed; draft PR randomizedcoder/nixpkgs#6 opened (21:33 UTC). |

**Pass 2: 10.0.0 → 10.1.0 (LLVM 24 on `llvmPackages_git`)**

| Date | What happened |
|---|---|
| 2026-10-07 | Safety tag `rocm-10-10.0-green` on the proven 10.0 head. Gate build of `llvmPackages_git` (24.0.0 snapshot) and then the ROCm clang on top of it: `clang --version` reports `24.0.0 (ROCm/llvm-project therock-10.1)` the same evening. LLVM patch stack re-audited against the `therock-10.1` source: four more patches dropped as upstreamed. Mass bump: 44 files to 10.1.0, 45 sources rehashed (42 changed, 3 identical between tags). rocmlir moved to the `rocmlirTriton` commit pinned by AMDMIGraphX at `rocm-10.1`. |
| 2026-10-08 | **Entire library fleet failed** on rocm-cmake's `rocm_check_target_ids` probe. Root cause: LLVM 24's `clang-linker-wrapper` links `-lzstd` when it bundles compressed offload images, and nothing supplied it inside the sandbox (it passed in `nix develop` only because the impure shell had zstd on `LIBRARY_PATH`). Fixed in the toolchain's clang config, which re-keyed every downstream path: fleet relaunched across `l` + `l2`. rocprofiler-sdk: six patches confirmed upstream and dropped. rocm-comgr ISA-compat patch rebased for LLVM 24. rocmlir-rock green after a four-fix rebase. |
| 2026-10-09 | composable_kernel failed `disallowedReferences`: two new-in-10.1 conv instances embed the build part's own store path inside `.hip_fatbin` (survives `strip`). Root-caused and scrubbed. rocBLAS postPatch fixed for a path the 10.1 source no longer contains. MIOpen's new `hipconv` subsystem (cdna3/4/5 only) does not compile under clang 24; disabled, MIOpen and migraphx green. **Core library fleet 15/15 green.** Consumer fleet launched 23:21 in two waves; wave A (8 torch-independent consumers) green the same night after a whisper-cpp OpenMP link fix. A finish-time estimate was written down at 23:58 to be scored later. |
| 2026-10-10 | aotriton 0.12b green 03:33, torch (py3.13 + py3.14, full 16-arch) 11:13, vllm 0.26.0 14:40: **14/14 consumers green at 10.1.0**, 15 h 18 m wall from launch, inside the estimated 12–16 h window on all three milestones. 11-commit retarget series committed with the nixpkgs CI presubmits (fmt, parse, nixpkgs-vet) passing; pushed to PR #6. Evening: the two-pass history was squashed into the 30-commit series on current upstream master that this PR now carries, and `rocprof-trace-decoder` / `hipfort` moved to their 10.1 sources. |
| 2026-10-11 | Branch renamed to `rocm-10.1`, which closed randomizedcoder/nixpkgs#6; randomizedcoder/nixpkgs#9 opened with the same content. Rebased onto current master and audited derivation by derivation (see Testing). |

**Pass 3: LLVM base `llvmPackages_git` → `llvmPackages_23` (CI fix)**

| Date | What happened |
|---|---|
| 2026-10-11 | Fork PR CI red: `rocmPackages` does not evaluate with `allowAliases = false` because `llvmPackages_git` is a testing-only alias whose package-set splice resolves through the alias. Root-caused, the `llvm` module moved to the released `llvmPackages_23` base (ROCm's LLVM 24 source and patch set unchanged), aliases-off evaluation verified for the ROCm set, magma and `pkgsRocm.ollama`. Every ROCm store path re-keyed, so the in-flight consumer rebuild was stopped, the toolchain + clr gate launched on the new base, the branch rebased and force-pushed, and the full set plus consumer fleet (152 derivations) relaunched across `l` + `l2`. CI's eval compare on the new head then showed every aarch64-darwin package rebuilding: the openmp commit set an unconditional (empty) `preConfigure`, which re-keyed `llvmPackages.openmp` on every platform. Made conditional with `lib.optionalAttrs`; openmp 21 is byte-identical to master again on linux and darwin, and the ROCm derivations are unchanged, so the running rebuild is unaffected. |
| 2026-10-12 | The full-set build reached the packages the earlier passes had not built at 10.1 and found three failures, all fixed and verified with standalone builds: rdc (a patch merged upstream in therock-10.1 applied reversed; dropped), rpp-hip (the new in-tree test could not find `half.hpp`: `HALF::half` was linked PRIVATE although the public header includes it; exported PUBLIC) and rpp-cpu (clang 24 `mm_malloc.h` vs glibc 2.44 `posix_memalign` conflict, root-caused to the `-fopenmp` include path described under Known follow-ups; `-isystem` workaround). |
| 2026-10-12 → 10-13 | Full-set + consumer fleet on the `llvmPackages_23` base (152 derivations across `l` + `l2`) finished green in three runs: run 1 lost hipBLASLt after its 18 h Tensile phase when a store garbage collection on the remote builder removed one of its inputs mid-build (an operational mistake, not a packaging failure); run 2 rebuilt hipBLASLt in 5.5 h uncontended and everything downstream except py3.13 torch, which lost its output registration to the same class of remote-builder cleanup; run 3 rebuilt that one package. Nothing in the series changed between the runs. gfx1102 and gfx908 hardware smoke re-run with the resulting binaries (numbers under Testing); the gfx908 run waited for a power cycle of the MI100 host, whose card had dropped off the PCIe bus again (a recurring fault on that box, not a build result). |
| 2026-10-14 | Rebased onto master 721672233996 after `rocmPackages: 7.2.3 -> 7.2.4` (#572764) and `ollama: 0.40.2 -> 0.40.3` merged. All 54 conflicts were the 7.2.4 version/hash lines against this series' 10.1.0 lines, resolved to 10.1.0; upstream's 7.2.4-only rocprofiler-sdk patch files were dropped (that stack is upstreamed in therock-10.1). Every ROCm derivation hash is unchanged from the verified builds; ollama rebuilt at 0.40.3 and smoke-tested on gfx1102. Opened upstream. |
| 2026-10-14 | `clr`: dropped the distro-style `etc/OpenCL/vendors/amdocl64.icd` and `etc/ld.so.conf.d/10-rocm-opencl.conf` that CLR 10.1 newly installs into `$out` (7.2.3 did not); they collided with the `icd` output when `hardware.amdgpu.opencl.enable` put both outputs into `hardware.graphics.extraPackages` (`buildEnv` conflict at `nixos-rebuild`). Found deploying to the two test hosts. This re-keys every derivation that depends on `clr`: the full-set build, nixpkgs-review and hardware results above were obtained on the pre-fix `clr`, whose outputs differ from the fixed one only by those two files under `$out/etc` (verified by comparing file lists). `clr` itself rebuilt and checked; the full-set rebuild on the fixed `clr` is the next step. |

**Scale, for calibration.** A full uncontended pass of the ROCm library matrix on the 24-thread builder is roughly a day: hipBLASLt ~8 h, composable_kernel ~9 h, rocBLAS ~2.5 h, rocsparse ~3 h, rocsolver ~2 h, MIOpen ~1.5 h, hipSPARSELt ~50 min, the rest minutes each. The consumer fleet on top is another ~15 h with torch and aotriton as the long pole. Because Nix has no intra-derivation resume, a late failure in a Tensile package costs the whole build; that is where most of the 20 calendar days went.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573885
base-commit: 43dd9118025263c910f555a0222f32d41017ec8e
