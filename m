From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.torch: fix MPISupport detection; add rdma-core to the runpath
Date: Mon, 12 Oct 2026 15:15:40 +0000
Message-ID: <573245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573245
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two commits.

### 1. `python3Packages.torch: put mpi in nativeBuildInputs for MPISupport`

With `MPISupport = true`, torch builds without MPI support. Nothing fails: CMake prints `Could NOT find MPI`, sets `USE_MPI` to `OFF`, and the build carries on.

FindMPI locates MPI through its compiler wrappers (`mpicc`, `mpicxx`), so they have to be on `PATH`. `mpi` was only in `buildInputs` (and `propagatedCxxBuildInputs`); with `strictDeps`, which Python packages use, that doesn't put the wrappers on `PATH`. This adds `mpi` to `nativeBuildInputs` when `MPISupport` is set.

It also sets `USE_MPI` from `MPISupport`. CMake defaults `USE_MPI` to `ON` and turns it off when MPI isn't found, so with `MPISupport = false` this changes nothing, but it records the choice explicitly instead of relying on MPI being absent. As a result, the default torch derivation changes hash and gets rebuilt.

### 2. `python3Packages.torch: add rdma-core to the runpath for TensorPipe`

TensorPipe, the transport behind `torch.distributed.rpc`, `dlopen`s `libibverbs.so.1` for its InfiniBand transport (`TP_ENABLE_IBV`) and, with CUDA, its GPUDirect RDMA channel (`TP_ENABLE_CUDA_GDR`). Both are built by default on Linux, but torch never links `libibverbs`, so without it on the runpath the `dlopen` fails and both silently stay unavailable. NVIDIA's PyTorch container loads it the same way (no `NEEDED` entry; `libibverbs` comes from the system's rdma-core). This adds `rdma-core` to `extraRunpaths` on Linux; it isn't propagated, since nothing needs it at build time. For CUDA builds with dynamic NCCL, rdma-core is already in the closure through NCCL's runpath.

Adding a second entry exposed a bug in `postPatchelfPhase`: it iterated `$extraRunpaths`, which under `__structuredAttrs` expands to the first array element only. That went unnoticed while `libnvrtc` was the only entry. It now iterates `"${extraRunpaths[@]}"`.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux (CMake configure only, see below)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests], on the newer CUDA torch with both commits rather than this branch's torch: `tests.tester-cudaAvailable.gpuCheck` (`torch.cuda.is_available()=True`, `torch.version.cuda='13.4'`) and `tests.tester-compileCuda.gpuCheck` pass, built with `nix build --option sandbox false` on a GB10 (SM 12.1, Ubuntu, driver 615.71.09) whose `system-features` include `cuda`. The host isn't NixOS, so I copied its driver libraries into `/run/opengl-driver/lib` (with `RUNPATH=$ORIGIN`, as the NixOS driver package has). The Nixpkgs used had my other open CUDA PRs applied (#573069, #573071, #573342, #573349, #573384, #573385, #573245, #559522), plus a newer torch (2.14, scikit-build-core) in place of `python3Packages.torch`. Not run inside the sandbox.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - Ran only the CMake configure step (`setup.py build --cmake-only`) of CPU `python3Packages.torch.override { MPISupport = true; }`, on master and on this branch:
    - master: `Could NOT find MPI (missing: MPI_C_FOUND MPI_CXX_FOUND)`, `USE_MPI:BOOL=OFF`, `MPI_CXX_COMPILER-NOTFOUND`
    - this branch: `Found MPI: TRUE (found version "3.1")` (Open MPI 5.0.11), `USE_MPI:BOOL=1`
  - I also made the same change to a CUDA build of torch with `MPISupport = true` and built it fully on aarch64-linux, but on a newer torch (scikit-build-core instead of `setup.py`). There, `torch.distributed.is_mpi_available()` returns `True`, and a 2-rank `all_reduce` on the `mpi` backend under `mpirun` returns the expected result.
  - The second commit, applied to a CUDA build of the newer torch I'm also building (2.14 with scikit-build-core, `config.cudaCapabilities = [ "12.1a" ]`, aarch64-linux, built fully):
    - `libtorch_cpu.so`, `libtorch_cuda.so` and `libtorch_python.so` have both `cuda_nvrtc-13.4.92-lib/lib` and `rdma-core-65.0/lib` in their RUNPATH. Before the loop fix, only the nvrtc entry was applied.
    - Starting a one-worker TensorPipe RPC agent with `LD_DEBUG=libs`: `libibverbs.so.1` is found in `rdma-core-65.0` and initialised, then unloaded again because this host has no RDMA devices (`/sys/class/infiniband` is empty). With the previous build, the search for `libibverbs.so.1` fails. An RPC round trip works in both.
    - Not tested on hardware with InfiniBand or RoCE devices.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

This change and PR description were prepared with Claude Code (Claude Opus 5.5).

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573245
base-commit: eb2192e16a1c201770963063be5635cd39d505ec
