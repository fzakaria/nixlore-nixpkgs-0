From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] treewide: remove tlType, make tlDeps into a function
Date: Sat, 21 Mar 2026 21:20:29 +0000
Message-ID: <502036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502036
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Remove `passthru.tlType` and `passthru.pkgs` from custom TeX packages (to eventually deprecate `texlive.combine`)
2. Make `passthru.tlDeps` into a function accepting a package set instead of hardcoding the `texlive` set (to eventually introduce `texliveUnstable`)
3. ~~Unrelated change: avoid that ugly `force-output.sh` derivation in `.withPackages`~~ removed to verify that the other changes do not affect the evaluation, will make this change another time

Change 1 ~and 3~ are trivial, but 2 is a little delicate and requires some testing. In my simple tests, both `texlive.combine` and `texlive.withPackages` keep working regardless of whether `tlDeps` is a function or a list, so this should be backward compatible.

To test this PR, you must call `texliveInfraOnly.withPackages (...)` and `texlive.combine { inherit (texlive) scheme-infraonly; ... }` with some packages not part of the `texlivePackages` set.

Please do not merge before #500729 in case it causes conflicts.

(Documentation updates will come later once I know we don't need any more changes pre 26.05.)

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
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/502036
base-commit: ff2beb728ffc252b0d7039b610298b88b2857970
