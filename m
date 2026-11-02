From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.flash-attn: fix cudaCapabilities handling
Date: Mon, 02 Nov 2026 21:45:52 +0000
Message-ID: <582424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582424
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

`setup.py` only emits `-gencode` flags for the exact archs 80, 90, 100 and 120, and silently drops every other requested capability (86, 89, 90a, 103, ...).
As soon as one of them matches, these explicit flags also make torch ignore `TORCH_CUDA_ARCH_LIST`. For instance, `cudaCapabilities = [ "8.9" "9.0" ]` only built `sm_90`, leaving no kernels for 8.9 GPUs.

The FA2 kernels are not tied to those exact archs: they are generic `sm_80+` code (guarded by `__CUDA_ARCH__ >= 800`), with sm8x-specific tuning selected at runtime.
So patch `setup.py` to emit no `-gencode` at all, and let torch build every requested capability from `TORCH_CUDA_ARCH_LIST`, like most other torch extensions in nixpkgs.

- Capabilities older than 8.0 (e.g. the default `7.5`) are filtered out, as they would only produce stubs that refuse to run.
- If none remain (e.g. `cudaCapabilities = [ "7.5" ]`), a `meta.problems` error is reported instead of building a library that can't run on any of the requested GPUs.
- With nixpkgs' default capabilities, flash-attn is now built natively for `8.0;8.6;8.9;9.0;10.0;10.3;12.0;12.1` instead of `8.0;9.0;10.0;12.0`, which roughly doubles its (already long) build time.

Disclaimer: PR assisted by Claude Code (Claude Opus 5.5)

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582424
base-commit: 99faf641a2977fdf121860f9e3369f148807ccca
