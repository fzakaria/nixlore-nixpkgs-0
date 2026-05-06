From: "roman-16" <roman-16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] proton-cli: init at 1.9.0
Date: Wed, 06 May 2026 21:00:55 +0000
Message-ID: <517435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517435
X-GitHub-Login: roman-16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial packaging of [proton-cli](https://github.com/roman-16/proton-cli),
an unofficial Go CLI that provides a unified command-line interface to the
Proton suite (Mail, Drive, Calendar, Contacts, Pass).

It complements the existing official Proton packages in nixpkgs
(`protonmail-bridge`, `proton-pass-cli`, `proton-vpn-cli`,
`proton-authenticator`, `protonmail-export`), which each target a single
service. `proton-cli` is a single binary covering all five.

The CLI ships an embedded webview helper to solve Proton's CAPTCHA-based
human-verification challenges from the terminal — that's why
`webkitgtk_4_1` and `gtk3` appear as Linux build inputs.

The package is built from source with `buildGoModule`, has
`__structuredAttrs = true;` per the current convention, and installs shell
completion for bash, zsh, and fish.

Upstream is actively maintained by [@roman-16](https://github.com/roman-16),
who is also adding themselves as the package maintainer in this PR.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

## Local CI output

`./ci/nixpkgs-vet.sh master`:
```
Validated successfully
```
`nixpkgs-review rev HEAD --branch master --no-shell` on `x86_64-linux`:
```
1 package built:
proton-cli
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517435
base-commit: 67376eec989841ae9c69a583f224746bc4d930c7
