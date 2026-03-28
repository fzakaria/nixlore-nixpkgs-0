From: "C0BECTb" <C0BECTb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] nixos/telemt: init module
Date: Sat, 28 Mar 2026 01:18:01 +0000
Message-ID: <504272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272
X-GitHub-Login: C0BECTb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

## Summary

**Telemt** - MTProxy for Telegram on Rust + Tokio.

This PR:
1. Adds me as a maintainer
2. Adds the missing [custom license](https://github.com/telemt/telemt/blob/main/LICENSE)
3. Introduces a NixOS module for telemt with a systemd service

## Changes

- `maintainers/maintainer-list.nix`: Added me
- `pkgs/by-name/te/telemt/package.nix`: Added `meta.license`
- `nixos/modules/services/networking/telemt.nix`: New module
- `nixos/modules/module-list.nix`: Registered the new module

## Motivation

The package alone isn't useful without a systemd service to run telemt as a system service.

## The NixOS module provides:

- Automatic systemd service setup
- Mutually exclusive declarative `settings` and imperative `configFile` options
- Option to automatically open the firewall port for service
- Proper sandboxing via systemd hardening options

## Testing

Manually verified:

- [x] Package builds: `nix-build -A telemt`
- [x] Declarative `settings` generates config and the service runs
- [x] Imperative `configFile` uses the provided file and the service runs
- [x] Assertion fires when the module is misconfigured

cc @r4v3n6101 (original package author)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/504272
base-commit: bdc8856144febb6c032d0c5452f9ab764e03b5ba
