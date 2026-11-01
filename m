From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] seabios-{coreboot,csm,qemu}: migrate overrides to by-name
Date: Sun, 01 Nov 2026 21:22:29 +0000
Message-ID: <581939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581939
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### AI/Automation Disclosure
- **Tool used:** GitHub Copilot
- **Extent of use:** Assisted in writing the PR description and organizing the bullet points detailing the refactoring changes.

This pull request refactors the packaging of the `seabios-coreboot`, `seabios-csm`, and `seabios-qemu` packages. Instead of defining these packages inline in `all-packages.nix`, each variant is now defined in its own separate package file. This change improves maintainability and clarity by modularizing the package definitions.

**Package refactoring and modularization:**

* Moved the definitions of `seabios-coreboot`, `seabios-csm`, and `seabios-qemu` from inline overrides in `pkgs/top-level/all-packages.nix` to dedicated package files under `pkgs/by-name/se/`. Each new file (`package.nix`) uses `seabios.override` with the appropriate `___build-type` value. [[1]](diffhunk://#diff-5c85728bf0b8f81d2dd1288bee6fb0f2c297e8501f1b2ab0ccd889b65f55e6a7R1-R7) [[2]](diffhunk://#diff-69582e5f2b690e31b5066bb280e007d1a9743d05020ebd33d090becae7e18299R1-R7) [[3]](diffhunk://#diff-a3050fb0238c25804a6e4f5c3bebd2723a1206806e122b5c0490fc7f6d984260R1-R7)
* Removed the inline override definitions for these packages from `all-packages.nix`, further centralizing and simplifying the main package list.

Assisted-by: Github Copilot

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581939
base-commit: 101a4098170f42680b7b6a0ecc5a30ebf2687960
