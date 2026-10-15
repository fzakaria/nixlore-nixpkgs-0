From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.{numba,numba-cuda,cuda-bindings}: find libcuda in cuda_compat's compat dir
Date: Thu, 15 Oct 2026 02:47:12 +0000
Message-ID: <574225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574225
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cuda_compat` installs `libcuda.so.1` into `$out/compat`, not `$out/lib`. With `config.enableCudaDriverCompat`, numba, numba-cuda and cuda-bindings pointed at `${cuda_compat}/lib/libcuda.so.1`, which doesn't exist. They now use the library directory directly (`${cuda_compat}/compat` or `${addDriverRunpath.driverLink}/lib`), as `autoAddCudaCompatRunpath` does.

Testing:
- Without `cuda_compat`, the generated patches for numba and cuda-bindings 13.4 are byte-identical to master's. The derivations change only because the patch templates changed.
- With `enableCudaDriverCompat` and CUDA 13.3 on x86_64-linux, I built numba, numba-cuda and cuda-bindings 13.3.1. Each now references `cuda13.3-cuda_compat-610.43.02/compat`, which contains `libcuda.so.1`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574225
base-commit: ddc4f6e886bd0718488284afd60098838dcbf4ff
