From: "ArtifyCZ" <ArtifyCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvmPackages_23.{clang,lldb,llvm}-manpages: fix broken build
Date: Mon, 28 Sep 2026 02:40:44 +0000
Message-ID: <567728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567728
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These manpages packages have never built successfully because LLVM v23.1 introduced some internal `llvm_sphinx` Python module for docs in the project. This module is present in `utils/docs/` and this directory is required to be put into `PYTHONPATH` therefore. LLVM does put `utils/docs/` to the `PYTHONPATH`, but it needs to see that Python module.

- https://github.com/NixOS/nixpkgs/issues/565344
- https://github.com/NixOS/nixpkgs/issues/566956
- https://github.com/NixOS/nixpkgs/issues/563742

Hydra reports:

- `llvmPackages_23.clang-manpages`
  - aarch64-linux: https://hydra.nixos.org/build/345298012
  - x86_64-linux: https://hydra.nixos.org/build/345298008
  - aarch64-darwin: https://hydra.nixos.org/build/346521680
- `llvmPackages_23.lldb-manpages`
  - aarch64-linux: https://hydra.nixos.org/build/345890690
  - x86_64-linux: https://hydra.nixos.org/build/345890691
  - aarch64-darwin: https://hydra.nixos.org/build/346521704
- `llvmPackages_23.llvm-manpages`
  - aarch64-linux: https://hydra.nixos.org/build/345298101
  - x86_64-linux: https://hydra.nixos.org/build/345298107
  - aarch64-darwin: https://hydra.nixos.org/build/345298104

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/567728
base-commit: 1dd1cea4b0a2d9f3b01fd7c1f070f9e2c418464f
