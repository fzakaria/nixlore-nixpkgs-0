From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] stdenv: compose custom and cross stages without recursive imports
Date: Sat, 18 Jul 2026 21:46:20 +0000
Message-ID: <543332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543332
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #542759
Supercedes #542784

`replaceStdenv` recursively imported the stdenv dispatcher to construct its vanilla package set. Besides duplicating bootstrap-stage selection, this made internal argument changes easy to miss and caused the `crossOverlays` regression.

Select the local bootstrap stages once in `pkgs/stdenv/default.nix`, then:

  - pass those stages directly to cross-stage composition;
  - append the replacement stdenv stage directly;
  - inline the now-trivial custom-stage module;
  - remove redundant platform assertions and local-stage arguments;
  - retain the established behavior that `replaceStdenv` is ignored for cross
    compilation in favor of `replaceCrossStdenv`;
  - add regression coverage for replacement, cross compilation, splicing, and
    stage composition.

Validation:
 
```sh
  nix-build \
    -A tests.top-level.platformEquality \
    -A tests.top-level.appendOverlaysPreservesSplicing \
    -A tests.top-level.replaceStdenv \
    -A tests.top-level.replaceStdenvIgnoredForCross \
    -A tests.top-level.massRebuildVariantComposition \
    -A tests.stdenv
```
 
Assisted-by: codex with gpt-5.6-sol-high

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/543332
base-commit: 35ce91e877c477d32ca0a9d3ac15ddd29d9da21a
