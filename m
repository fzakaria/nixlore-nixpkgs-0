From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openblas: use D16-compatible kernels for generic ARMv7
Date: Sat, 10 Oct 2026 23:51:54 +0000
Message-ID: <572636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572636
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generic armv7l-linux platform configures GCC with fpu = "vfpv3-d16"
in lib/systems/platforms.nix, so only d0-d15 are guaranteed. OpenBLAS
ARMV7 kernels use d16-d31, causing assembler errors with the default
toolchain.

Default to its ARMV6 target, whose VFP kernels use d0-d15.

Error reproduction (before):
```
$ nix-build https://github.com/NixOS/nixpkgs/archive/ae4cb6f9e4fe3a39958da9db116b9e325373edf1.tar.gz -A pkgsCross.armv7l-hf-multiplatform.openblas
...
/build/ccWinU8T.s: Assembler messages:
/build/source/kernel/arm/gemv_n_vfpv3.S:111: Error: D register out of range for selected VFP version -- `fldd d24,[fp,#-228]'
/build/source/kernel/arm/gemv_n_vfpv3.S:634:  Info: macro invoked from here
/build/source/kernel/arm/gemv_n_vfpv3.S:112: Error: D register out of range for selected VFP version -- `vmov.f64 d25,d24'
/build/source/kernel/arm/gemv_n_vfpv3.S:634:  Info: macro invoked from here
...
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572636
base-commit: 4fef7664ea9ab79c5c384642db5ad321a951449b
