From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [25.11] pythonnet, clr-loader: upgrade .NET build stack to match #486605
Date: Mon, 09 Mar 2026 19:07:20 +0000
Message-ID: <498312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498312
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Backport of https://github.com/NixOS/nixpkgs/pull/486605 to `release-25.11`.

Cherry-picked from:

- `fbcf4d55133c76902a08cad245616aa6a98930d6` (`clr-loader: 0.2.7.post0 -> 0.2.10`)
- `e8c92f13ea9301db298e84b333a2263220758549` (`pythonnet: upgrade build to .NET 10 SDK`)

Conflict resolution for `release-25.11`: kept `format = "pyproject"` in `clr-loader` and `pythonnet`, while carrying over the .NET 10 and Python 3.14 disablement changes from `master`.

Validated locally on `x86_64-linux` with:

- `nix --extra-experimental-features 'nix-command flakes' build -L .#python3Packages.clr-loader`
- `nix --extra-experimental-features 'nix-command flakes' build -L .#python3Packages.pythonnet`

Package tests:

- `clr-loader`: `4 passed, 3 skipped, 6 deselected`
- `pythonnet`: `462 passed, 5 skipped, 1 xpassed`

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/498312
base-commit: 7f8b8875bdb38a70c7b5ceb9ba6a6a8d69859e16
