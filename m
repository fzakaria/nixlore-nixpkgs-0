From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hw-probe: migrate to finalAttrs; enable strictDeps and __structuredAttrs
Date: Wed, 01 Jul 2026 17:41:49 +0000
Message-ID: <537512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537512
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `hw-probe` by moving its Nix expression to a new location, updating its dependencies to use `perlPackages`, and making the derivation more idiomatic and maintainable. The changes improve consistency with modern Nixpkgs practices and enhance maintainability.

**Package relocation and refactoring:**

* Moved the `hw-probe` package definition from `pkgs/tools/system/hw-probe/default.nix` to `pkgs/by-name/hw/hw-probe/package.nix`, aligning it with the by-name directory structure.
* Updated the derivation to use the more idiomatic `stdenv.mkDerivation (finalAttrs: { ... })` form, added `strictDeps` and `__structuredAttrs` for better build hygiene and attribute structuring.

**Dependency and wrapping improvements:**

* Switched Perl dependencies to use `perlPackages` (e.g., `perlPackages.LWP`), and updated the `PERL5LIB` environment setup to use `perlPackages.makePerlPath`, improving dependency management and compatibility. [[1]](diffhunk://#diff-1816853b60f519ba9f95a8d766aeaea20926658431d9c2250785c55bc1ac5162L6-R8) [[2]](diffhunk://#diff-1816853b60f519ba9f95a8d766aeaea20926658431d9c2250785c55bc1ac5162L128-R131)
* Improved the `wrapProgram` invocation by supporting array arguments for `makeWrapperArgs`, making the wrapping logic more robust.

**Nixpkgs integration:**

* Removed the old reference to `hw-probe` from `all-packages.nix`, as it will now be picked up via the by-name mechanism.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/537512
base-commit: ead11c34d46b029597fd47946fc9bc234ab3c296
