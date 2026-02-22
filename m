From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] various: migrate ocaml packages to by name
Date: Sun, 22 Feb 2026 01:49:05 +0000
Message-ID: <492916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492916
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates several OCaml-based package definitions to use the `ocaml-ng` infrastructure and pins specific OCaml versions for improved consistency and compatibility. The changes primarily affect how OCaml dependencies are imported and referenced in each package, often by introducing a `let` binding for `ocamlPackages` or `ocaml`. Additionally, some files are renamed and reorganized for better maintainability.

**Migration to `ocaml-ng` and Version Pinning:**

- Replaced direct usage of `ocaml` or `ocamlPackages` with `ocaml-ng`, and explicitly pinned OCaml versions (such as `ocamlPackages_4_12`, `ocamlPackages_4_14`, or `ocamlPackages_4_14_unsafe_string`) in the following packages:
  - `abella`, `advi`, `coccinelle`, `comby`, `cubicle`, `ekrhyper`, `glsurf`, `jackline`, `leo2`, `megam`, `mldonkey`, `orpie`, `prooftree`, `rml`

- Updated references within package definitions to use the newly defined `ocamlPackages` or `ocaml` variables, ensuring all OCaml dependencies are consistently sourced from the specified version.

**Code Organization and Maintainability:**

- Refactored package files to use a `let` binding for OCaml dependencies, improving clarity and maintainability across all affected packages.

**File Renaming and Reorganization:**

- Renamed and reorganized package files to the `pkgs/by-name` directory structure, aligning with current best practices for package organization (all references).

These changes modernize the handling of OCaml dependencies, making the packages easier to maintain and less prone to versioning issues.

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/492916
base-commit: a0f7a00b81ec08c96307776476fed52328864e56
