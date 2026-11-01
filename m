From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] factorio-{,headless,demo,space-age}{,-experimental}: migrate to by-name
Date: Sun, 01 Nov 2026 16:53:05 +0000
Message-ID: <581831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581831
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### AI/Automation Disclosure
- **Tool used:** GitHub Copilot
- **Extent of use:** Assisted in writing the PR description and organizing the bullet points detailing the refactoring changes.

This pull request refactors how different Factorio package variants are defined in the Nixpkgs repository. Instead of defining all the `factorio-*` variants directly in `all-packages.nix`, each variant now has its own `package.nix` file under `pkgs/by-name/fa/`, which uses `factorio.override` with the appropriate parameters. This change improves maintainability and modularity.

**Refactoring of Factorio package definitions:**

* Moved the definitions for all `factorio-*` variants (such as `factorio-demo`, `factorio-headless`, `factorio-space-age`, and their experimental versions) from `pkgs/top-level/all-packages.nix` into individual `package.nix` files under `pkgs/by-name/fa/`.
* Each new `package.nix` file defines its variant by calling `factorio.override` with the correct `releaseType` and `experimental` parameters:
  - `factorio-demo` and `factorio-demo-experimental` (`releaseType = "demo"`, with/without `experimental = true`) [[1]](diffhunk://#diff-d9237e18e3da975d2bb500a11081735102d4c383f3e6cd934ba5e3359f77d3f1R1-R7) [[2]](diffhunk://#diff-968d2f8f36b65c5d2f50c5bf2f3b6bc32ceb5f7324f7cb1ca6ef432c25cd034cR1-R8)
  - `factorio-headless` and `factorio-headless-experimental` (`releaseType = "headless"`, with/without `experimental = true`) [[1]](diffhunk://#diff-6306693cd19c9748e5ab84fe31df955a88d75e7d3d26d8e4c4295163d5fc99bbR1-R7) [[2]](diffhunk://#diff-5c3f5bb60eb3409fc8b405dd4d4750492edd4c5f7d694d6fdcacaf07bb642e7eR1-R8)
  - `factorio-experimental` (`releaseType = "alpha"`, `experimental = true`)
  - `factorio-space-age` and `factorio-space-age-experimental` (`releaseType = "expansion"`, with/without `experimental = true`) [[1]](diffhunk://#diff-a32f71c55c0df740495a72c512378d3a5b3e0786fc529f79024be192d806d6bdR1-R7) [[2]](diffhunk://#diff-08acb46841128497d83d4bb854cb10b7751d4d9cf6c7a751c97cdc2cab07423bR1-R8)

This modularization makes it easier to manage and update individual Factorio variants in the future.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/581831
base-commit: 65105b3e32806aa578127c77c6a83bcf616122cf
