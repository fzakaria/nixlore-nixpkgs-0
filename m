From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.cuda_nvcc: link nvvm/lib64 to lib before CUDA 13
Date: Wed, 14 Oct 2026 19:47:40 +0000
Message-ID: <574119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574119
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before CUDA 13, `cuda_nvcc` renames `nvvm/lib64` to `nvvm/lib`. `nvlink` loads `../nvvm/lib64/libnvvm.so` for device link-time optimization, so linking with `-dlto` fails:

```
nvlink fatal   : elfLink linker library load error
```

(`strace` shows the failed `openat` of `nvvm/lib64/libnvvm.so`; `LD_LIBRARY_PATH` doesn't help.) This adds a `lib64 -> lib` symlink: the layout stdenv's `move-lib64.sh` fixup hook produces for an output's top-level `lib64`, and what CUDA 13's `cuda_nvcc` already gets that way (its NVVM comes from `libnvvm`, where `nvvm/` is lifted to the top level). Before CUDA 13, `lib64` sits under `nvvm/` in `cuda_nvcc`, out of the hook's reach, and the manual rename dropped the link.

Rebuilds the CUDA 12 package sets; CUDA 13's `cuda_nvcc` is unchanged.

## Testing

On aarch64-linux, a two-file program compiled with `nvcc -rdc=true -dlto` fails to link on master and, with this change, links and prints the expected result on a GB10 for CUDA 12.6, 12.8, and 12.9. It also fixes the cuSolverDx device link in MathDx's CUDA 12 `gpuCheck` (#574105).

On x86_64-linux, the same program fails to link on master for CUDA 12.6, 12.8, and 12.9 (`nvlink fatal   : elfLink linker library load error`) and, with this change, links and prints the expected result on an RTX 4090 (SM 8.9). MathDx's CUDA 12.6, 12.8, and 12.9 `gpuCheck`s fail to device-link cuSolverDx's `posv_batched` without this change and pass with it on the 4090.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/574119
base-commit: 5c801add8b988ddd0955cfeec0aea331a803af21
