From: "x7c2d" <x7c2d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/modemmanager: new systemd-networkd integration
Date: Sun, 03 May 2026 10:18:42 +0000
Message-ID: <516073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516073
X-GitHub-Login: x7c2d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd v260 release has a new ModemManager integration for systemd-networkd. I've had a PR (https://github.com/NixOS/nixpkgs/pull/513521) merged for configuring the networkd side of things but found the following are needed in the `nixos/modemmanager` module:

1. a new Polkit rule to allow systemd-networkd to communicate with ModemManager
2. a way to start `ModemManager.service` automatically
   + (see also: https://github.com/NixOS/nixpkgs/issues/270809)

In testing this I've also found that the ModemManager.service does not stop cleanly and that changing the service `KillMode=mixed` fixes this (see [`man systemd.kill`](https://www.freedesktop.org/software/systemd/man/latest/systemd.kill.html)).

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

## NixOS test results

- `nixosTests.networking.networkd` fails with `AssertionError: fou1 exists`

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516073`
Commit: `cabcc3873e5ac62ad64a0c82dff1630d9143440c`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516073
base-commit: 9b0e5bb104df3977a005d3a0f3cce6fad0708c96
