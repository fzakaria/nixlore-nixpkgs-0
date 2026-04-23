From: "krishnans2006" <krishnans2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] logic2-automation: init at 1.0.11
Date: Thu, 23 Apr 2026 04:17:47 +0000
Message-ID: <512633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512633
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This packages [logic2-automation](https://github.com/saleae/logic2-automation), a Python API that allows scripts to interface with the [Saleae Logic 2](https://github.com/NixOS/nixpkgs/blob/162f04bf3dd222187388bc990a8678170d594419/pkgs/by-name/sa/saleae-logic-2/package.nix) desktop application. This allows automatic triggering and analysis for many logic analyzers.

For examples of the package being used, see [here](https://github.com/sigpwny/2025-csaw-esc/tree/main/challenges/set1).

Tests are disabled, since all tests require communicating via gRPC with the actual Logic 2 application (which is difficult to set up, and unfree). I was able to get around the unfree test input issue using `passthru.tests` (creating a new derivation), but was not able to get gRPC communication working between `logic2-automation` and `saleae-logic-2` in the test context.

As a simple manual test, I installed this package with a dev shell and the script [here](https://saleae.github.io/logic2-automation/getting_started.html#using-the-python-automation-api) worked perfectly.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/512633
base-commit: 622f2241d044608ce482aaca3e71a4f6a1961374
