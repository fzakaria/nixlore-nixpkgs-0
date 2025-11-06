From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cuda_compat: failed to build after nixpkgs update
Date: Thu, 06 Nov 2025 21:10:46 +0000
Message-ID: <458799.c3499406035@nixpkgs.nixlore.dev>
In-Reply-To: <458799@nixpkgs.nixlore.dev>
References: <458799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458799#issuecomment-3499406035
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also happened to me when running `nixpkgs-review pr 459164 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'` on x86_64. #459164 adds a (needed) buildDep to ucx, but ucx apparently did not depend on `cuda_compat` in an way; I assume what's happening is that a derivation exists that depends on both ucx and ucc which somehow transitively depends on `cuda_compat`. Here's my `nix-output-monitor` screen from that build in case someone is able to read more into it than I am:

```
scipopt-scip> [ 54%] Building C object src/CMakeFiles/scip.dir/scip/reader_pip.c.o
scipopt-scip> [ 54%] Building C object src/CMakeFiles/libscip.dir/scip/sepa_zerohalf.c.o
scipopt-scip> [ 55%] Building C object src/CMakeFiles/scip.dir/scip/reader_pbm.c.o
scipopt-scip> [ 55%] Building C object src/CMakeFiles/libscip.dir/scip/treemodel.c.o
scipopt-scip> [ 55%] Building C object src/CMakeFiles/scip.dir/scip/reader_ppm.c.o
┏━ 31 Errors: 
 ⋮ 
┃          /nix/store/nx3zrq28qgajxyg50rk1xa0vph8ns71f-cuda12.8-cuda_nvcc-12.8.93
┃ error: Cannot build '/nix/store/vrfdm7mm4zpqcf9h2gy160zsqvcz1113-cuda12.8-cuda_cccl-12.8.90.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/03372430dmi7rx8dv4i9wym0mh20mx3s-cuda12.8-cuda_cccl-12.8.90
┃ error: Cannot build '/nix/store/p27hwqmxa52vi5c2r43gz8jy7qdzirlq-auto-add-cuda-compat-runpath-hook.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/4zya584dfp321hgi5d0yp82ab232wadn-auto-add-cuda-compat-runpath-hook
┃ error: Cannot build '/nix/store/r7sgq2qvkhc89dfhnf6ak5kp2cbirzkm-cuda12.8-cuda_compat-12.8.39468522.drv'.
┃        Reason: builder failed with exit code 1.
┃        Output paths:
┃          /nix/store/6lnv84qhzjsdyiqli7wdw5a6v5fl108d-cuda12.8-cuda_compat-12.8.39468522
┃        Last 15 log lines:
┃        > structuredAttrs is enabled
┃        > source: sourcing buildRedistHook.bash (hostOffset=-1) (targetOffset=0)
┃        > buildRedistHookRegistration: added unpackCudaLibSubdir to postUnpackHooks
┃        > buildRedistHookRegistration: added unpackCudaPkgConfigDirs to postUnpackHooks
┃        > buildRedistHookRegistration: added patchCudaPkgConfig to prePatchHooks
┃        > buildRedistHookRegistration: added checkCudaFhsRefs to postInstallCheckHooks
┃        > buildRedistHookRegistration: added checkCudaNonEmptyOutputs to postInstallCheckHooks
┃        > buildRedistHookRegistration: added fixupPropagatedBuildOutputsForMultipleOutputs to preFixupHooks
┃        > buildRedistHookRegistration: added fixupCudaPropagatedBuildOutputsToOut to postFixupHooks
┃        > Sourcing auto-add-driver-runpath-hook
┃        > Using autoAddDriverRunpath
┃        > Sourcing fix-elf-files.sh
┃        > Sourcing mark-for-cudatoolkit-root-hook
┃        > Running phase: unpackPhase
┃        > variable $src or $srcs should point to the source
┃        For full logs, run:
┃          nix log /nix/store/r7sgq2qvkhc89dfhnf6ak5kp2cbirzkm-cuda12.8-cuda_compat-12.8.39468522.drv
┣━ Dependency Graph:
┃       ┌─ ⏵ scipopt-scip-9.2.3 (buildPhase) ⏱ 52s
┃    ┌─ ⏸ scipopt-ug-1.0.0-beta6
┃    │  ┌─ ⏵ python3.13-torch-2.9.0 (buildPhase) ⏱ 38m11s
┃    ├─ ⏸ python3.13-torchio-0.20.23
┃    │  ┌─ ⏵ python3.13-gym-0.26.2 (pytestCheckPhase) ⏱ 40m32s
┃    ├─ ⏸ python3.13-baselines-0.1.6
┃    │        ┌─ ⏵ python3.12-imageio-2.37.2 (pytestCheckPhase) ⏱ 39s
┃    │     ┌─ ⏸ python3.12-scikit-image-0.25.2
┃    │  ┌─ ⏸ python3.12-plotly-6.3.1
┃    │  │  ┌─ ⏵ python3.12-torch-2.9.0 (buildPhase) ⏱ 1h8m35s
┃    │  ├─ ⏸ python3.12-monty-2025.3.3
┃    ├─ ⏸ python3.12-pymatgen-2025.6.14
┃    │  ┌─ ⏵ python3.13-jax-0.8.0 (pytestCheckPhase) ⏱ 1h15m53s
┃    ├─ ⏸ python3.13-nifty8-8.5.7
┃    │                 ┌─ ⏵ cuda12.8-cuda_compat-12.8.39468522 (unpackPhase) ⏱ 3h3m47s
┃    │              ┌─ ⏸ auto-add-cuda-compat-runpath-hook
┃    │           ┌─ ⏸ cuda12.8-cuda_cccl-12.8.90
┃    │        ┌─ ⏸ cuda12.8-nccl-2.28.7-1
┃    │     ┌─ ⏸ ucc-1.5.1
┃    │  ┌─ ⏸ openmpi-5.0.9
┃    ├─ ⏸ check-pkg-config-openmpi
┃    ├─ ⏵ petsc-3.24.1 (buildPhase) ⏱ 17m25s
┃    ├─ ⏵ petsc-3.24.1 (buildPhase) ⏱ 28m30s
┃    ├─ ⏵ petsc-3.24.1 (buildPhase) ⏱ 29m29s
┃    ├─ ⏵ elpa-2025.06.001 (configurePhase) ⏱ 41m44s
┃    ├─ ⏵ pdi-1.9.2 (buildPhase) ⏱ 1h46m43s
┃    ├─ ⏵ parmetis-4.0.3-unstable-2023-03-26 (configurePhase) ⏱ 1h46m46s
┃    ├─ ⏵ dcgm-4.3.1 (checkPhase) ⏱ 2h30m30s
┃    ├─ ⏵ dbcsr-2.8.0 (checkPhase) ⏱ 2h41m20s
┃ ┌─ ⏸ env
┃ ⏸ review-shell
┣━━━ Builds               │ Downloads      
┗━ ∑ ⏵ 15 │ ✔ 182 │ ⏸ 167 │ ↓ 0 │ ↓ 0 │ ⏸ 2 │ ⏱ 3h4m54s
```
