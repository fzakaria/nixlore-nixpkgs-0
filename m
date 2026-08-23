From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cgal{,_5}: migrate to by-name; use strictDeps and structuredAttrs
Date: Sun, 23 Aug 2026 23:25:34 +0000
Message-ID: <555893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555893
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request makes improvements to the packaging of CGAL and CGAL 5 in Nixpkgs, focusing on stricter dependency management, improved attribute structuring, and a patch to correct installation paths. It also updates the file structure for CGAL 5 to better align with Nixpkgs conventions.

**Packaging improvements for CGAL and CGAL 5:**

* Added `strictDeps = true` and `__structuredAttrs = true` to both `cgal` and `cgal_5` derivations to enforce stricter dependency resolution and structured attribute handling. [[1]](diffhunk://#diff-76aad73108e347fe326d602947b60feee14bd792d7979cc6a41104c263f466e1R21-R23) [[2]](diffhunk://#diff-ffb339a23c5aab0eaf7002eb72ba69ec11fe6c279f36214731345e5fc265e7bcR20-R22)

**Build and installation fixes:**

* Added a patch (`cgal_path.patch`) for CGAL 5 to set installation paths without prefixing the install prefix, ensuring correct include, module, and library directories in the generated CMake configuration.

**Repository structure and maintenance:**

* Renamed `pkgs/by-name/cg/cgal/5.nix` to `pkgs/by-name/cg/cgal_5/package.nix` for consistency with naming conventions.
* Removed the old reference to `cgal_5` from `all-packages.nix`, reflecting the file move and update.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/555893
base-commit: 1bc8c48b2ebf225534d5f5d6241acbfbfa537774
