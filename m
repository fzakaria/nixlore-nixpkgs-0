From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] gcc-unwrapped: enable static-pie by default for static builds
Date: Thu, 30 Apr 2026 23:24:27 +0000
Message-ID: <515233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515233
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables static-pie by default for static builds by using `--with-specs` at GCC configure time to alter default flag behavior, improving our ASLR coverage.

Prerequisites:

- #515205

It is likely this counts as a breaking change and needs to wait for staging branch off, although I'm not sure. [Asked in the release management channel](https://matrix.to/#/!aGqRytqbCECitOFhbt:nixos.org/$YXDxxhCXBgWbnrdZbzNAur8QW3YJqqLrZLItWXNri1s?via=nixos.org&via=matrix.org&via=nixos.dev) for input.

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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515233 --package hello --package libev --package pkgsStatic.hello --package pkgsStatic.libev --package bat --package pkgsStatic.bat`
Commit: `eecd41887b963fcb89608a5c4a1e451cb2c72085`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- bat
- hello
- libev
- pkgsStatic.bat
- pkgsStatic.hello
- pkgsStatic.libev

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515233
base-commit: a74aacf43c809cb8f216bc62a8228710341f0bab
