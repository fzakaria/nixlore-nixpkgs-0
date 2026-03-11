From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] calcpad: init at version 7.6.2
Date: Wed, 11 Mar 2026 00:01:31 +0000
Message-ID: <498674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498674
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Init `calcpad` at Version 7.6.2

`calcpad` is tool for performing mathematical and engineering calculations,  [project homepage](https://calcpad.eu/), [code repository](https://github.com/Proektsoftbg/Calcpad).

The tool provides an online version and a desktop version. This PR packages the desktop version.

Note that the GUI only works on Microsoft Windows[^1], but the CLI is cross-platform. This PR packages the `calcpad` CLI, which can be used to process calculations and produce formatted `html`, `pdf` and `docx` reports of said calculations.

[^1]: A Linux port for the GUI is in the roadmap, see https://github.com/Proektsoftbg/Calcpad/discussions/601.

#### Testing
- The tool provides its own testing suite that has been enabled. It runs and passes when I build the package. However, because of the nature of the tests they can randomly fail due to floating point precision errors. Therefore, `doCheck` is set to `false` here to prevent `Hydra` builds failing randomly. In general, the test suite should be ran locally every time the package is updated.
- Basic functionality of the Cli tool has been tested, basic mathematics, alongside the `HELP` and `SETTINGS` commands.
- Exporting of a file to `html`, `pdf` and `docx` has been performed using the example file located here: https://github.com/Proektsoftbg/Calcpad/blob/main/Calcpad.Cli/Examples/Mathematics/Combinatorics.cpd

Follow on from: https://github.com/NixOS/nixpkgs/pull/452802

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/498674
base-commit: 17dfb423c22e05917501bae79d343269b28140d8
