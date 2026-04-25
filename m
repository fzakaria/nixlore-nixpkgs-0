From: "x7c2d" <x7c2d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd-networkd: add new options for v260
Date: Sat, 25 Apr 2026 23:44:01 +0000
Message-ID: <513521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513521
X-GitHub-Login: x7c2d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd 260 introduces some new linkConfig options to configure ethernet devices and a new [MobileNetwork] section (and options) to configure cellular network connections using a new integration with ModemManager.

- https://github.com/systemd/systemd/releases/tag/v260

The one thing I am unsure of is if this option check is the most appropriate:

```nix
(assertValuesSomeOfOr "AllowedAuthenticationMechanisms" [
  "none" "pap" "chap" "mschap" "mschapv2" "eap"
] "")
```



The `systemd.network` man page (see [here](https://www.freedesktop.org/software/systemd/man/260/systemd.network.html#AllowedAuthenticationMechanisms=)) says the value should be: 

> Specifies the white-space separated list of "none", "pap", "chap", "mschap", "mschapv2", or "eap" methods. ... Defaults to unset and an automatically picked authentication method will be used.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/513521
base-commit: 6c723ca1bfeb8feebaef284be06a2d8ea3d0b3fa
