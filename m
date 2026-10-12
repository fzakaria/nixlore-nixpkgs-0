From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.nvidia-cutlass-dsl: 4.7.1 -> 4.8.0
Date: Mon, 12 Oct 2026 20:14:44 +0000
Message-ID: <573349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573349
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/NVIDIA/cutlass/blob/v4.8.0/CHANGELOG.md

This bumps `nvidia-cutlass-dsl`, and with it `nvidia-cutlass-dsl-libs-base`, to 4.8.0.

PyTorch's `torch._native` only enables its CuTe DSL kernel overrides for an explicit set of `nvidia-cutlass-dsl` versions: 4.4.1, 4.4.2, 4.5.2, 4.8.0.dev0 and 4.8.0 (`_CUTEDSL_REQUIRED_VERSIONS` in `torch/_native/cutedsl_utils.py`). It doesn't accept 4.7.1, so with the current version those overrides stay off.

The wheel hashes come from PyPI's published sha256 digests for 4.8.0, covering `base`, `cu12` and `cu13` × x86_64/aarch64 × cp311–cp314, plus `core` and the metadata wheel. All 24 platform wheels were then fetched with the hashes parsed back out of `default.nix`, and every one matched.

A second commit, `python3Packages.nvidia-cutlass-dsl-libs-base: fetch the core wheel with hashes.core`, fixes two things I found while checking the dependencies against the 4.8.0 wheel metadata:
- The core wheel's fetcher repeated its hash as a literal, so `hashes.core`, which `prefetch.sh` regenerates, was never used. An update following `prefetch.sh` would have left the core wheel on the old hash.
- `cuda-python` is dropped from `pythonRemoveDeps`, since the 4.8.0 wheel no longer requires it. The 4.8.0 metadata also no longer lists `numpy`, but `cutlass/_mlir/ir.py` still imports it, so it stays a dependency.

## Things done

- Built on platform:
  - [x] x86_64-linux (`config.cudaSupport = true;`, Python 3.14, on a remote builder: `nvidia-cutlass-dsl` and `nvidia-cutlass-dsl-libs-base` with CUDA 13.4, and `nvidia-cutlass-dsl-libs-base` overridden with `cudaPackages_12` for the `cu12` wheel; `pythonImportsCheck` passed)
  - [x] aarch64-linux (same three)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - `import cutlass` works, and `importlib.metadata.version("nvidia-cutlass-dsl")` is `4.8.0`.
  - With the same 4.8.0 wheels and install steps applied as an override to an environment containing a PyTorch 2.14 build, `flash-attn-4` 4.0.0.beta34 and `quack-kernels` 0.6.5, on a GB10 (SM 12.1):
    - `torch._native` reports CuTe DSL 4.8.0 as an accepted version;
    - `flex_attention(..., kernel_options={"BACKEND": "FLASH"})` runs, with max abs error `4.88e-04` against SDPA (bf16).
    - That run needed `CUTE_DSL_ARCH=sm_121a` on a non-NixOS host, because of the separate `cuda-bindings` driver-loading issue fixed in #573342.
  - Dependents `flash-attn-4` and `quack-kernels` evaluate.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573349
base-commit: 0cc69f989c452224d037e52e806accca39a0e127
