From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.gpytorch: fix build
Date: Tue, 24 Feb 2026 23:41:43 +0000
Message-ID: <493846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493846
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Fixes an incompatibility with the latest `numpy`.
```
=========================== short test summary info ============================
FAILED test/examples/test_spectral_mixture_gp_regression.py::TestSpectralMixtureGPRegression::test_spectral_mixture_gp_mean_abs_error - AttributeError: module 'numpy' has no attribute 'trapz'. Did you mean: 'trace'?
FAILED test/kernels/test_spectral_mixture_kernel.py::TestSpectralMixtureKernel::test_active_dims_list - AttributeError: module 'numpy' has no attribute 'trapz'. Did you mean: 'trace'?
FAILED test/kernels/test_spectral_mixture_kernel.py::TestSpectralMixtureKernel::test_active_dims_range - AttributeError: module 'numpy' has no attribute 'trapz'. Did you mean: 'trace'?
FAILED test/kernels/test_spectral_mixture_kernel.py::TestSpectralMixtureKernel::test_no_batch_kernel_single_batch_x - AttributeError: module 'numpy' has no attribute 'trapz'. Did you mean: 'trace'?
FAILED test/kernels/test_spectral_mixture_kernel.py::TestSpectralMixtureKernel::test_single_batch_kernel_single_batch_x - AttributeError: module 'numpy' has no attribute 'trapz'. Did you mean: 'trace'?
FAILED test/kernels/test_spectral_mixture_kernel.py::TestSpectralMixtureKernel::test_smoke_double_batch_kernel_double_batch_x - AttributeError: module 'numpy' has no attribute 'trapz'. Did you mean: 'trace'?
==== 6 failed, 2275 passed, 1 skipped, 9 deselected, 440 warnings in 29.91s ====
```
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/493846
base-commit: 203535560384ba15ff862bf7f1bdd747a4f92288
