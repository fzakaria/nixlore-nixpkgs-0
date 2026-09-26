From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.aotriton: 0.11.1b -> 0.12b (fix rocm torch builds)
Date: Sat, 26 Sep 2026 14:43:55 +0000
Message-ID: <562330.c5847165094@nixpkgs.nixlore.dev>
In-Reply-To: <562330@nixpkgs.nixlore.dev>
References: <562330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562330#issuecomment-5847165094
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some slightly dirty work to produce these reviews:
- Base commit c184c86b7748ba31a4239d78c45931038c6a2e56.
- `nodejs` does not build at that commit so all of it's dependencies are excluded. (including torch, separate targeted build follows later)
- `openmpi`, `casadi`, `arrow-cpp`, `apache-orc`  patches cherry-picked from future staging commits.
- `clr.localGpuTargets` set to `[ "gfx900" ]` to save building all archs for several packages.
- Several additional rocm packages changed to respect `localGpuTargets` where `gpuTargets` was already present as a parameter.
- `xyce` takes ~1-2 hours to run tests on a single core. Ignored to avoid clogging parallel builds.

[rocmPackages.llvm.llvm](https://github.com/NixOS/nixpkgs/issues/565696) patched to avoid incompatible `llvm` patch introduced after c184c86b7748ba31a4239d78c45931038c6a2e56.
- https://github.com/NixOS/nixpkgs/pull/567075

Broken on master packages ignored:
- [python3.13-dbt-common-1.37.3](https://hydra.nixos.org/job/nixpkgs/unstable/python313Packages.dbt-common.x86_64-linux)
- [python3.13-google-cloud-dataproc-5.24.0](https://hydra.nixos.org/job/nixpkgs/unstable/python313Packages.google-cloud-dataproc.x86_64-linux)
- [python3Packages.ignite](https://hydra.nixos.org/job/nixos/unstable/nixpkgs.python314Packages.ignite.x86_64-linux)
- [python3Packages.pymatreader](https://github.com/NixOS/nixpkgs/pull/564839)
- [python313Packages.fickling](https://hydra.nixos.org/job/nixos/unstable/nixpkgs.python313Packages.fickling.x86_64-linux)
- [migrate](https://hydra.nixos.org/job/nixpkgs/unstable/migrate.x86_64-linux)
- [mysql-workbench](https://hydra.nixos.org/job/nixpkgs/unstable/mysql-workbench.x86_64-linux)
- `petsc`, `pflotran`, `dolfinx`, `getdp`, `precice`, https://github.com/NixOS/nixpkgs/issues/566900
- `sirius`, `cp2k`, https://github.com/NixOS/nixpkgs/pull/564480
- `python31*Packages.*` failures in the `rocmSupport` review are a combination of the previous 2 points

Building without `rocmSupport`
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --skip-package-regex .*(mysql-workbench).*`
Commit: `90fb9922a2aee5b96060c9f65db8391c0a1ca757`

---
### `x86_64-linux`

  ⏩ 5 packages marked as broken and skipped:

- haskellPackages.LogicGrowsOnTrees-MPI
- haskellPackages.haskell-mpi
- haskellPackages.sde-solver
- librsb
- rocmPackages.composable_kernel_base

  ✅ 177 packages built:

- apache-orc
- cudaPackages.libcudss
- cudaPackages.libnvshmem
- dbcsr
- dcgm
- dl-poly-classic-mpi
- dolfinx
- dtcmp
- elpa
- fftwMpi
- getdp
- globalarrays
- globalarrays-ilp64
- gromacsCudaMpi
- gromacsDoubleMpi
- gromacsMpi
- haskellPackages.mpi-hs
- haskellPackages.mpi-hs-binary
- haskellPackages.mpi-hs-cereal
- haskellPackages.mpi-hs-store
- hdf5-fortran-mpi
- hdf5-mpi
- highfive-mpi
- hpcg
- hpl
- hypre
- ior
- kagen
- kahip
- kaminpar
- lammps-mpi
- libcircle
- libmbd
- libsupermesh
- libvdwxc
- lwgrp
- magma (magma-hip)
- mpi (openmpi)
- mpifileutils
- mumps-mpi
- nest-mpi
- netcdf-mpi
- neuron-mpi
- nwchem
- octopus
- ollama-rocm
- osu-micro-benchmarks
- p4est
- p4est-dbg
- p4est-sc
- p4est-sc-dbg
- parmetis
- petsc
- pfft
- pflotran
- pnetcdf
- pnfft
- precice
- prometheus-dcgm-exporter
- python313Packages.adios2
- python313Packages.aerosandbox
- python313Packages.casadi
- python313Packages.catalyst
- python313Packages.conduit
- python313Packages.conduit-mpi
- python313Packages.example-robot-data
- python313Packages.fenics-dolfinx
- python313Packages.firedrake
- python313Packages.gpaw
- python313Packages.h5py-mpi
- arpack-mpi
- cudaPackages.libcublasmp
- python313Packages.hoomd-blue
- python313Packages.mpi-pytest
- python313Packages.mpi4py
- python313Packages.ndcurves
- python313Packages.nest
- python313Packages.neuralfoil
- python313Packages.nifty8
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.pinocchio
- python313Packages.pyorc
- python313Packages.pyprecice
- python313Packages.kahip
- python313Packages.sirius
- python313Packages.tsid
- python314Packages.adios2
- python313Packages.slepc4py
- python314Packages.aerosandbox
- catalyst
- python314Packages.catalyst
- python314Packages.conduit-mpi
- chickenPackages_5.chickenEggs.mpi
- costa
- python314Packages.example-robot-data
- python314Packages.conduit
- python314Packages.gpaw
- adios2
- python314Packages.kahip
- python314Packages.h5py-mpi
- python314Packages.mpi-pytest
- python314Packages.mpi4py
- cp2k
- python314Packages.hoomd-blue
- python314Packages.neuralfoil
- python314Packages.nifty8
- python314Packages.nest
- python314Packages.petsc4py
- python314Packages.pinocchio
- python314Packages.pyorc
- python313Packages.libsupermesh
- python314Packages.pyprecice
- python314Packages.slepc4py
- python314Packages.tsid
- python314Packages.petsctools
- quantum-espresso
- raxml-mpi
- python314Packages.libsupermesh
- rocmPackages.aotriton
- rocmPackages.hipblaslt
- rocmPackages.hipcub
- rocmPackages.hipfft
- rocmPackages.hiprand
- rocmPackages.hipsolver
- rocmPackages.hipsparse
- rocmPackages.hipsparselt
- rocmPackages.migraphx
- rocmPackages.miopen (rocmPackages.miopen-hip)
- python314Packages.sirius
- rocmPackages.mpi (rocmPackages.openmpi)
- rocmPackages.composable_kernel
- rocmPackages.rccl
- rocmPackages.rocblas
- rocmPackages.rocfft
- rocmPackages.rocprim
- rocmPackages.rocprofiler
- rocmPackages.rocprofiler-sdk
- rocmPackages.rocrand
- rocmPackages.rocshmem
- rocmPackages.rocsolver
- rocmPackages.rocsparse
- rocmPackages.rocthrust
- rocmPackages.rocwmma
- rocmPackages.rpp (rocmPackages.rpp-hip)
- rocmPackages.rpp-cpu
- scalapack
- scalapack-ilp64
- siesta
- siesta-mpi
- sirius
- scipopt-ug
- spfft
- spla
- stable-diffusion-cpp-rocm
- superlu_dist
- slepc
- python314Packages.firedrake
- rocmPackages.hipblas
- python314Packages.fenics-dolfinx
- rocmPackages.rocalution
- python314Packages.casadi
- tests.testers.hasCmakeConfigModules.boost-has-boost_mpi
- tests.testers.hasCmakeConfigModules.boost_mpi-does-not-have-mpi
- tmpi
- trilinos-mpi
- tt-metal
- viskores
- python314Packages.ndcurves
- zluda
- tests.pkg-config.defaultPkgConfigPackages.ompi-c
- tests.pkg-config.defaultPkgConfigPackages.ompi
- tests.pkg-config.defaultPkgConfigPackages.ompi-f77
- tests.pkg-config.defaultPkgConfigPackages.ompi-cxx
- tests.pkg-config.defaultPkgConfigPackages.ompi-f90
- tests.pkg-config.defaultPkgConfigPackages.ompi-fort
- xyce-parallel

Building with `rocmSupport`
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --extra-nixpkgs-config '{ rocmSupport = true; }' --skip-package-regex .*(mysql-workbench|xyce)`
Commit: `dcb5b018d58aa4e8ce0dc0dc43bc6b2b18059390`

---
### `x86_64-linux`

  ⏩ 5 packages marked as broken and skipped:

- haskellPackages.LogicGrowsOnTrees-MPI
- haskellPackages.haskell-mpi
- haskellPackages.sde-solver
- librsb
- rocmPackages.composable_kernel_base

  ❌ 22 packages failed to build:

- dolfinx
- getdp
- petsc
- pflotran
- precice
- python313Packages.fenics-dolfinx
- python313Packages.firedrake
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.pyprecice
- python313Packages.sirius
- python313Packages.slepc4py
- python314Packages.fenics-dolfinx
- python314Packages.petsc4py
- python314Packages.petsctools
- python314Packages.pyprecice
- python314Packages.sirius
- python314Packages.slepc4py
- sirius
- slepc
- python314Packages.firedrake
- cp2k

  ✅ 161 packages built:

- arpack-mpi
- cudaPackages.libcublasmp
- cudaPackages.libcudss
- cudaPackages.libnvshmem
- dbcsr
- dcgm
- dl-poly-classic-mpi
- dtcmp
- elpa
- fftwMpi
- generic-sycl-components
- globalarrays
- globalarrays-ilp64
- gromacsCudaMpi
- gromacsDoubleMpi
- gromacsMpi
- haskellPackages.mpi-hs
- haskellPackages.mpi-hs-binary
- haskellPackages.mpi-hs-cereal
- haskellPackages.mpi-hs-store
- hdf5-fortran-mpi
- hdf5-mpi
- highfive-mpi
- hpcg
- hpl
- hypre
- intel-llvm
- intelLlvmStdenv
- ior
- kagen
- kahip
- kaminpar
- lammps-mpi
- libcircle
- libmbd
- libsupermesh
- libvdwxc
- lwgrp
- magma (magma-hip)
- mpi (openmpi, rocmPackages.mpi, rocmPackages.openmpi)
- mpifileutils
- mumps-mpi
- nest-mpi
- netcdf-mpi
- neuron-mpi
- nwchem
- octopus
- ollama (ollama-rocm)
- oneMath
- onedpl
- osu-micro-benchmarks
- p4est
- p4est-dbg
- p4est-sc
- p4est-sc-dbg
- parmetis
- pfft
- pnetcdf
- pnfft
- prometheus-dcgm-exporter
- python313Packages.adios2
- python313Packages.aerosandbox
- python313Packages.casadi
- python313Packages.catalyst
- python313Packages.conduit
- python313Packages.conduit-mpi
- python313Packages.example-robot-data
- python313Packages.gpaw
- python313Packages.h5py-mpi
- python313Packages.hoomd-blue
- python313Packages.kahip
- python313Packages.libsupermesh
- python313Packages.mpi-pytest
- python313Packages.mpi4py
- python313Packages.ndcurves
- python313Packages.nest
- python313Packages.neuralfoil
- python313Packages.nifty8
- python313Packages.pinocchio
- python313Packages.pyorc
- python313Packages.tsid
- costa
- python314Packages.adios2
- python314Packages.casadi
- python314Packages.catalyst
- python314Packages.conduit
- python314Packages.conduit-mpi
- python314Packages.example-robot-data
- catalyst
- python314Packages.gpaw
- python314Packages.h5py-mpi
- chickenPackages_5.chickenEggs.mpi
- python314Packages.kahip
- python314Packages.hoomd-blue
- python314Packages.mpi-pytest
- python314Packages.mpi4py
- python314Packages.ndcurves
- python314Packages.nest
- python314Packages.neuralfoil
- python314Packages.nifty8
- python314Packages.pinocchio
- python314Packages.pyorc
- apache-orc
- python314Packages.libsupermesh
- python314Packages.tsid
- raxml-mpi
- adios2
- rocmPackages.aotriton
- rocmPackages.hipblas
- rocmPackages.hipblaslt
- rocmPackages.hipcub
- rocmPackages.hipfft
- rocmPackages.hiprand
- rocmPackages.composable_kernel
- rocmPackages.hipsolver
- rocmPackages.hipsparselt
- quantum-espresso
- rocmPackages.migraphx
- rocmPackages.rccl
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocfft
- rocmPackages.rocprim
- rocmPackages.rocprofiler
- rocmPackages.rocprofiler-sdk
- rocmPackages.rocrand
- rocmPackages.rocshmem
- rocmPackages.rocsolver
- rocmPackages.rocsparse
- rocmPackages.rocthrust
- rocmPackages.rocwmma
- rocmPackages.rpp (rocmPackages.rpp-hip)
- rocmPackages.rpp-cpu
- scalapack
- scalapack-ilp64
- scipopt-ug
- siesta
- siesta-mpi
- spfft
- spla
- stable-diffusion-cpp (stable-diffusion-cpp-rocm)
- stable-diffusion-cpp-cuda
- stable-diffusion-cpp-vulkan
- superlu_dist
- rocmPackages.miopen (rocmPackages.miopen-hip)
- ctranslate2
- rocmPackages.hipsparse
- tests.testers.hasCmakeConfigModules.boost-has-boost_mpi
- tests.testers.hasCmakeConfigModules.boost_mpi-does-not-have-mpi
- tmpi
- trilinos-mpi
- tt-metal
- viskores
- zluda
- python314Packages.aerosandbox
- tests.pkg-config.defaultPkgConfigPackages.ompi
- tests.pkg-config.defaultPkgConfigPackages.ompi-cxx
- tests.pkg-config.defaultPkgConfigPackages.ompi-c
- tests.pkg-config.defaultPkgConfigPackages.ompi-f77
- tests.pkg-config.defaultPkgConfigPackages.ompi-f90
- tests.pkg-config.defaultPkgConfigPackages.ompi-fort

Progress. `torch` and `migraphx` among others do not build in that set. Work continues.
