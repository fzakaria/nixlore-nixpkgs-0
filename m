From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.nccl: stabilize source hash across tag changes
Date: Fri, 04 Dec 2026 01:32:37 +0000
Message-ID: <597291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597291
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, attempting to build this package fails with a hash mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/7ic7nh97vrppp1r2qdqmhipb80i0mzp7-source.drv':
         specified: sha256-MlUF8m2yBTGcfq0t6Fd5W3rpsmQNC38EXctdfY/eVYs=
            got:    sha256-KOZdtcINYsXe25MW22hYAVpSZ22OXI8qTeEddUTCrZ0=
```
This is because GitHub generates a `.git_archival.txt` for the tarball that `fetchFromGitHub` gets, and the contents of that file depend on `git describe`, whose output can change if a new tag is created that points to the same commit. The `postFetch` script for this package attempts to counteract some of this, but it is insufficient. A couple days ago it looked like this:
```
node: 351f33fd087e0c4d0cfb99f1c61dc13da7996c28
node-date: 2026-11-23T16:38:49-08:00
describe-name: nccl4py-v0.7.0rc1-16
```
And today it looks like this:
```
node: 351f33fd087e0c4d0cfb99f1c61dc13da7996c28
node-date: 2026-11-23T16:38:49-08:00
describe-name: nccl4py-v0.7.0-6
```
This PR modifies the `postFetch` script so it looks like this instead:
```
node: 351f33fd087e0c4d0cfb99f1c61dc13da7996c28
node-date: 2026-11-23T16:38:49-08:00
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 2b909cb1722b945e3dc93295da6972b6bc20cfb6 → 56b645405b302fdae61c22cc914254bdae531b11
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 2b909cb1722b945e3dc93295da6972b6bc20cfb6 --head 56b645405b302fdae61c22cc914254bdae531b11
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ❌ · 1 package
- `cudaPackages.nccl-ep`

🚫 → ✅ · 29 packages (27 unique)
- `cudaPackages.cuquantum`
- `cudaPackages.libcublasmp`
- `cudaPackages.libcudss.tests.cmake-config`
- `cudaPackages.libcudss`
- `cudaPackages.libcusolvermp`
- `cudaPackages.libcutensor`
- `cudaPackages.libnvshmem`
- `cudaPackages.nccl-tests.tests.withMpi`
- `cudaPackages.nccl-tests`
- `cudaPackages.nccl`
- `opensplatWithCuda`
- `python313Packages.cupy`
- `python313Packages.jax-cuda13-pjrt`
- `python313Packages.jax-cuda13-plugin`
- `python313Packages.torch-bin`
- `python313Packages.torchWithCuda.tests.tester-compileCuda` = `python314Packages.torchWithCuda.tests.tester-compileCuda`
- `python313Packages.torchWithCuda.tests.tester-cudaAvailable` = `python314Packages.torchWithCuda.tests.tester-cudaAvailable`
- `python313Packages.torchWithCuda`
- `python313Packages.torchaudio-bin`
- `python313Packages.torchvision-bin`
- `python314Packages.cupy`
- `python314Packages.jax-cuda13-pjrt`
- `python314Packages.jax-cuda13-plugin`
- `python314Packages.torch-bin`
- `python314Packages.torchWithCuda`
- `python314Packages.torchaudio-bin`
- `python314Packages.torchvision-bin`

### `aarch64-linux`

🚫 → ❌ · 3 packages
- `cudaPackages.nccl-ep`
- `python313Packages.torchWithCuda`
- `python314Packages.cupy`

🚫 → ✅ · 27 packages (25 unique)
- `cudaPackages.cuquantum`
- `cudaPackages.libcublasmp`
- `cudaPackages.libcudss.tests.cmake-config`
- `cudaPackages.libcudss`
- `cudaPackages.libcusolvermp`
- `cudaPackages.libcutensor`
- `cudaPackages.libnvshmem`
- `cudaPackages.nccl-tests.tests.withMpi`
- `cudaPackages.nccl-tests`
- `cudaPackages.nccl`
- `opensplatWithCuda`
- `python313Packages.cupy`
- `python313Packages.jax-cuda13-pjrt`
- `python313Packages.jax-cuda13-plugin`
- `python313Packages.torch-bin`
- `python313Packages.torchWithCuda.tests.tester-compileCuda` = `python314Packages.torchWithCuda.tests.tester-compileCuda`
- `python313Packages.torchWithCuda.tests.tester-cudaAvailable` = `python314Packages.torchWithCuda.tests.tester-cudaAvailable`
- `python313Packages.torchaudio-bin`
- `python313Packages.torchvision-bin`
- `python314Packages.jax-cuda13-pjrt`
- `python314Packages.jax-cuda13-plugin`
- `python314Packages.torch-bin`
- `python314Packages.torchWithCuda`
- `python314Packages.torchaudio-bin`
- `python314Packages.torchvision-bin`

### `aarch64-darwin`

No changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597291
base-commit: aeedb093c55f6ccd71cd4f839a57e64481e923fe
