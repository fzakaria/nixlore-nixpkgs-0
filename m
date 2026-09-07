From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xla: add opt-in CUDA support and PJRT regression tests
Date: Mon, 07 Sep 2026 01:52:42 +0000
Message-ID: <560740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560740
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Why

Remove XLA's dependency on nixpkgs `llvmPackages_18` in preparation for its retirement, as raised in https://github.com/NixOS/nixpkgs/issues/558504. Following the alternative discussed there after newer-Clang builds failed, use XLA's pinned hermetic Clang 18.1.8 while keeping the existing XLA source revision. This PR also adds opt-in CUDA support and PJRT regression tests; the default remains CPU-only. CUDA is opt-in (`xla.override { cudaSupport = true; }`, or the usual `config.cudaSupport`); the default remains CPU-only and free of CUDA runtime dependencies. Both variants keep the existing XLA source revision/version.

## Approach

- Replace the `llvmPackages_18` dependency with XLA's pinned hermetic Clang 18.1.8.
- Preserve `configure.py`, make downloaded hermetic tools executable on Nix, normalize fixed-output Bazel repositories for offline builds, and propagate CUDA settings into Bazel exec configurations. Keep dependency preparation focused on actual repairs instead of duplicating downstream build failures with generic tool and shebang diagnostics.
- Derive ordered SASS/PTX targets from the selected `cudaPackages.flags` and `config.cudaCapabilities` / `config.cudaForwardCompat`, rather than hardcoding architectures.
- Build standard `symlinkJoin` local layouts, with ordinary join-order semantics, from explicitly selected nixpkgs CUDA, cuDNN, and NCCL outputs. Retain the narrow guard against the four packaged CCCL header trees, then regenerate Bazel's local repositories offline through `LOCAL_CUDA_PATH`, `LOCAL_CUDNN_PATH`, and `LOCAL_NCCL_PATH`. Exclude those generated repositories from the fixed-output dependency archive; keep only the path-independent `local_config_nccl` scaffolding required by Bazel 7 while routing selected NCCL bindings through `cuda_nccl`.
- Separate the build-time driver from the host-provided NVIDIA runtime driver. Retain XLA's pinned CCCL 3.2.0 and NVSHMEM 3.2.5 as compatibility exceptions while using the selected nixpkgs CUDA, cuDNN, and NCCL packages directly.
- Compile the full selected `cudaPackages.cuda_nvcc` output into XLA's default CUDA data directory so standalone PJRT clients can find `ptxas`, `nvlink`, and libdevice without toolkit discovery variables. Retaining nvcc and its normal transitive host GCC is an intentional simplicity tradeoff; explicit data-directory flags still override the default.
- Keep the flattened installation, but order copies deterministically and remove stale runfiles manifests. Keep reader-facing explanations outside generated Starlark and shell strings; the final cleanup changes only comments and one blank line in evaluated scripts.
- Add reusable selected-package `passthru.tests` and matching `passthru.testers`: installed-header compilation, actual PJRT compilation/execution/readback and numerical negatives, HLO Host/Interpreter comparison, one-rank NCCL all-reduce, ELF/closure/install assertions, licensing, and GPU scheduling. Retain the targeted selected-package reconstruction because `finalAttrs.finalPackage` keeps downstream `overrideAttrs` linkage but does not expose the outer callPackage `.override`. The package-local README documents durable commands and the coverage matrix.
- Add configure-only checks sharing the cached dependency archive and an inexpensive literal-fixture checker regression suite. Match upstream insertion-ordered deduplication after original-last PTX selection, without incorrectly deduplicating repeated emitted SASS.

## Important limitations

- **Packaged CUDA stack with retained compatibility exceptions:** Bazel now consumes explicitly selected nixpkgs CUDA, cuDNN, and NCCL package outputs through standard `symlinkJoin` layouts with a narrow four-path packaged-CCCL guard. XLA still retains its pinned CCCL 3.2.0 and NVSHMEM 3.2.5, and a real driver remains a controlled build-only input while the host supplies the runtime NVIDIA driver. Alternate selected packages and dependency hashes have evaluation/configuration and override-propagation coverage, not full-build or GPU-runtime validation.
- **Standalone installed-plugin compiler discovery is fixed for the tested CUDA configuration.** The rebuilt package directly retains the full selected nvcc output and its normal transitive host GCC as intentional runtime dependencies. PJRT passed with toolkit `PATH`, `XLA_FLAGS`, `CUDA_HOME`, and `CUDA_PATH` absent. The validation exercised compilation plus a libdevice-intended sine operation, but did not prove an actual `nvlink` invocation.
- **NVSHMEM IBRC bare-soname/RDMA discovery is an uncovered potential gap.** CLI rdma-core RUNPATH and ELF linkage checks do not prove transport loading or communication.
- The pre-cleanup full-nvcc package and checks passed on an RTX 3060 with toolkit discovery variables cleared: PJRT arithmetic and `stablehlo.sine` readback, the deliberate numerical negative, Host-versus-Interpreter HLO, and one-rank NCCL all passed. The final comment/whitespace cleanup changed the CPU and CUDA package derivation identities without changing evaluated executable scripts beyond comment-only lines and one blank line; the new derivations were not rebuilt. The validation container denied mount namespaces, so those remote commands used `sandbox=false`. **NixOS sandbox GPU mount-hook integration is unverified**; portable checks still require the `cuda` system feature and contain no sandbox escape or successful skip. The GPU run remains pre-cleanup evidence and is not evidence for the new derivation identities.
- The CUDA-built HLO check compares CPU Host with Interpreter; only its loader dependency requires a GPU host. Actual CUDA computation coverage is PJRT nonconstant arithmetic and `stablehlo.sine`, not the HLO fixture.
- No broad matmul, cuDNN convolution, multi-rank collectives, RDMA, multi-GPU, other GPU models, GPU HLO execution, upstream XLA suite, identical-derivation reproducibility, or execution of every installed binary is claimed.

## Validation

Validation details
The four complexity reductions were validated as a frozen five-file delta:
- Pre-cleanup CPU package: `/nix/store/rvn3r76c3akn2d9cmjz7fpr38w0v1izb-xla-0-unstable-2026-02-21.drv` → `/nix/store/0ham1cynq1gn604a6b8fj5ka0avc0dzv-xla-0-unstable-2026-02-21`; build https://nixbuild.net/builds/11928229 passed. The final cleanup evaluates to `/nix/store/7ryzq2v3x6if8flxn7cwr0xjzpwbdg9f-xla-0-unstable-2026-02-21.drv` → `/nix/store/6zlaqdwngwljh4igr5m0gq366bm8nlcd-xla-0-unstable-2026-02-21`, which was not built.
- Pre-cleanup CUDA package: `/nix/store/n8rj1wwg8cwx7xxmb5bljcd0p9hxn9pf-xla-0-unstable-2026-02-21.drv` → `/nix/store/jzns1mlhhwjwqjv1jniwx5vymll62r00-xla-0-unstable-2026-02-21`; build https://nixbuild.net/builds/11928323 passed. The final cleanup evaluates to `/nix/store/zam3vr1gxpx0s575j3y7r6r1lbzqsrac-xla-0-unstable-2026-02-21.drv` → `/nix/store/38z5m71nh0mgsmwd1zi1n5dgv9naqv1h-xla-0-unstable-2026-02-21`, which was not built.
- Both pre-cleanup package variants rebuilt successfully. Their fixed-output dependency archives were reused at the expected output identities and passed content verification. The final cleanup changed those fixed-output derivation identities because builder comments moved, while their fixed outputs remained unchanged; the new fixed-output derivations were not built.
- Pre-cleanup physical-GPU checks used PJRT `/nix/store/ysqy90zncmq04wvhc6dgr7qlcbh0ixq1-xla-pjrt-cuda.drv`, HLO `/nix/store/rdsws6i74imnwg9x30g6yrj763cwg9mk-xla-hlo-cuda.drv`, and NCCL `/nix/store/j206r6xncab3021ak7n1d8jjckknvspn-xla-nccl-cuda.drv`.
- Before the cleanup, hardware-free checks passed for both standalone and CUDA-package CPU PJRT semantics, HLO Host/Interpreter, install/ELF/closure boundaries, metadata, default/custom/override configuration, selected full-nvcc propagation, and local prerequisite/tester builds.
- Fresh RTX 3060 execution of the pre-cleanup checks passed nonconstant PJRT CUDA arithmetic and `stablehlo.sine` readback plus its intended numerical negative, Host-versus-Interpreter HLO (`0/1 runs failed`), and NCCL 23102 one-rank all-reduce (`7`). HLO is not a GPU computation, and NCCL coverage is one rank on one GPU, not multi-GPU or RDMA.
- Applicable scoped checks on the final cleanup passed: strict XLA evaluation, Nix parsing, nixfmt, CI-pinned scoped treefmt, `git diff --check`, and six evaluated CPU/CUDA script comparisons. Each script equals its pre-cleanup form after removing comment-only lines and the one requested blank line. The pre-cleanup head had also passed `nixpkgs-vet` and checker fixtures.

GitHub CI for the final amended head https://github.com/samuela/nixpkgs/commit/4f535dcf4c48aafd82e77b1e82e23b8ca290e106 had not yet been observed; no additional snapshot, wait, or polling was performed. The successful workflow https://github.com/NixOS/nixpkgs/actions/runs/34697414381 validated the previous source head https://github.com/samuela/nixpkgs/commit/d00e2f3ebf4c386e59721e2cef0981a0ffabd6ef only, not the final amended head. These CI jobs do not establish an XLA build or runtime test on Darwin or aarch64. The earlier runs https://github.com/NixOS/nixpkgs/actions/runs/34672471430 and https://github.com/NixOS/nixpkgs/actions/runs/34544382461 validated still earlier heads only and are historical.

The following builds have different derivation identities from the current combined implementation. They tested earlier implementations and are historical context, not current evidence:
- CPU build before the complexity reductions: https://nixbuild.net/builds/11814008
- CUDA `symlinkJoin` build before the complexity reductions: https://nixbuild.net/builds/11917754
- CUDA full-nvcc build before the `symlinkJoin` simplification: https://nixbuild.net/builds/11862233
- CUDA minimal runtime-tools build: https://nixbuild.net/builds/11864590
- CUDA packaged-dependency build: https://nixbuild.net/builds/11847375
- CUDA, with the selected manifest-fed cuDNN: https://nixbuild.net/builds/11828582
- Correct-hash shared Bazel dependency archive: https://nixbuild.net/builds/11826043
- Updated installed-output checks, including https://nixbuild.net/builds/11832839

The following commands passed against the earlier implementation. Their package and test outputs are not reused as evidence for the current implementation:
```sh
nix-instantiate --eval --strict --json pkgs/by-name/xl/xla/tests/eval.nix --arg nixpkgs ./.

nix-build --builders '' --no-out-link --expr '
  let p = import ./. {}; x = p.xla.override { cudaSupport = false; };
  in [ x.tests.cpu x.tests.hlo x.tests.install x.tests.metadata ]
'
nix-build --builders '' --no-out-link --expr '
  let p = import ./. { config.allowUnfree = true; };
      x = p.xla.override { cudaSupport = true; };
  in [ x.tests.cpu x.tests.cuda.install x.tests.cuda.metadata ]
'
```
In that earlier implementation, both CPU-plugin variants compiled/executed/read back `(x+y)*x`, verified `f32[2,3]` values `3 -6 6 1 4 48`, and rejected the intended numerical and wrong-platform negatives. Its install checks audited 1644/1854 dynamic ELFs respectively, with zero missing CPU libraries and only four permitted host `libcuda.so.1` misses for CUDA. These test and install results are historical, not evidence for the current derivations.

The earlier implementation's configure-only derivations passed for default capabilities (SASS 75,80,86,89,90,100,103,120,121; PTX 121), custom `[8.0,8.9]` without PTX, and duplicate `[8.0,8.0]` without PTX (SASS 80 once): https://nixbuild.net/builds/11833651, https://nixbuild.net/builds/11833652, https://nixbuild.net/builds/11833654. No XLA/NCCL/dependency archive rebuild was needed for those checks. `tests.cuda.configureChecker` also passed six test methods / 14 independent literal fixtures covering duplicate ordering, both forwarding policies, original-last PTX selection, repeated SASS, and stale/incorrect PTX rejection. These results describe the earlier implementation rather than the current derivations.

GPU checks can normally be scheduled with:
```sh
nix-build --no-out-link --expr '
  let x = (import ./. { config.allowUnfree = true; }).xla.override { cudaSupport = true; };
  in [ x.tests.cuda.pjrt x.tests.cuda.hlo x.tests.cuda.nccl ]
'
```
The pre-cleanup full-nvcc GPU checks were executed from these derivations:
```sh
NIX_REMOTE=local nix-store -r \
  /nix/store/ysqy90zncmq04wvhc6dgr7qlcbh0ixq1-xla-pjrt-cuda.drv \
  /nix/store/rdsws6i74imnwg9x30g6yrj763cwg9mk-xla-hlo-cuda.drv \
  /nix/store/j206r6xncab3021ak7n1d8jjckknvspn-xla-nccl-cuda.drv \
  --option sandbox false --option system-features cuda
```
CUDA PJRT compiled and executed nonconstant arithmetic and `stablehlo.sine` with toolkit discovery variables cleared, read both results back, and rejected the intended post-readback numerical negative with exit 1. The arithmetic result was `f32[2,3] 3 -6 6 1 4 48`; the sine result was `f32[2,3] 0.14112 0.14112 0.909297 0.909297 -0.841471 -0.279415`. HLO reported `0/1 runs failed` for Host/Interpreter, not CUDA HLO. NCCL's selected header/runtime agreement and one-rank all-reduce passed with version 23102 and result `7`. The unsigned remote result outputs were intentionally not imported into the local Nix store; their exported archive and hashes were integrity-checked without bypassing trust.

Earlier CI-related checks also passed treefmt, `nixpkgs-vet`, Nix/Lix parsing and restricted evaluation, Ruff/Python checks, `git diff --check`, clang-format, and shellcheck. The corresponding current local checks are summarized above.

Whole-repository/multi-platform evaluation, shell/manual/tarball/lib builds, CI-infrastructure tests, and GitHub-only automation were not reproduced locally: their sources are unchanged and this validation is scoped to XLA. `nixpkgs-review` was not run. The branch retains its tested base to avoid gratuitous XLA rebuilds. GitHub successfully evaluated the previous source head's test merge; CI for the final amended head had not yet been observed without waiting.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy] (draft exemption; disclosure above): gpt-6-astra

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560740
base-commit: a9ce71c3f258c442311fac6d376b39b160498d6a
