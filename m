From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cudaPackages.cudnn-frontend: 1.31.0 -> 1.32.0; python3Packages.transformer-engine: backport fixes for crashes at process exit
Date: Fri, 23 Oct 2026 17:07:23 +0000
Message-ID: <577950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577950
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes two crashes at process exit:

- `cudaPackages.cudnn-frontend`: 1.31.0 -> 1.32.0 ([changelog](https://github.com/NVIDIA/cudnn-frontend/releases/tag/v1.32.0)). 1.32.0 contains https://github.com/NVIDIA/cudnn-frontend/commit/473a2c8f767a4681915c7dc16b874f1877534413 (from https://github.com/NVIDIA/cudnn-frontend/pull/1565). In 1.31.0, a static that releases an execution plan at exit can read `get_cuda_symbol()`'s handle map after it has been destroyed.
  - `python3Packages.nvidia-cudnn-frontend` builds from the same source. Its bindings moved from pybind11 to nanobind 3, so it now builds with `nanobind_3`, and its Python build drops upstream's `-Werror`: with glibc 2.44, Python's `pyconfig.h` redefines `_POSIX_C_SOURCE` and `_XOPEN_SOURCE`.
  - `python3Packages.nvidia-cudnn-frontend` now uses `cudaPackages.cudnn-frontend`'s update script, since the nix-update script it inherited can't update a version it inherits.
- `python3Packages.transformer-engine`: https://github.com/NVIDIA/TransformerEngine/commit/dd628d3a11b7b52908ea5b7bba7d38d739df6f55 (from https://github.com/NVIDIA/TransformerEngine/pull/3733, merged), which fixes the same kind of destruction-order crash in its `KernelManager`. No release contains it yet.

Testing:

- On x86_64-linux, `cudaPackages.cudnn-frontend` (all outputs, including samples and tests) and `python3Packages.nvidia-cudnn-frontend` (including its runtime-dependency and import checks) build.
- `python3Packages.transformer-engine` compiles against cudnn-frontend's headers, so it rebuilds, and I haven't rebuilt it against 1.32.0.
- Earlier, on an RTX 4090, a fused-attention script captured in a CUDA graph and `test_torch_compile.py` exited with 139 before these fixes and with 0 after. That run used 1.31.0 with the same cudnn-frontend change applied as a patch, and I haven't repeated it with 1.32.0.
- At 1.32.0, the update scripts of cudnn-frontend and nvidia-cudnn-frontend make no changes.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577950
base-commit: 6f2870ee6fdd69ef42330567482bcb2f5635b8c6
