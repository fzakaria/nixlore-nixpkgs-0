From: "Olauge-Secret" <Olauge-Secret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] home-assistant: pin python-roborock to 4.15.0 for 2026.2.x compatibility
Date: Mon, 16 Mar 2026 15:01:52 +0000
Message-ID: <500419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500419
X-GitHub-Login: Olauge-Secret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

Resolves #500395

`python-roborock` was updated to 4.17.1 in #495067, which introduced breaking API changes (`fan_power_options` renamed to `fan_speed_options`). This causes the roborock vacuum component in home-assistant 2026.2.3 to crash with:
```
AttributeError: 'StatusTrait' object has no attribute 'fan_power_options'. Did you mean: 'fan_speed_options'?
```
The fix in upstream home-assistant is in 2026.3.0, but nixpkgs currently ships 2026.2.3.

## Changes

- Pins `python-roborock` to 4.15.0 (last version compatible with home-assistant 2026.2.x) in the home-assistant package overrides
- Pins `pyrate-limiter` to 3.9.0 for this override, since `python-roborock` 4.15.0 requires `pyrate-limiter >=3.7.0,<4` while nixpkgs ships 4.0.2

This override can be removed once home-assistant is updated to 2026.3.x.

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

cc @fabaff

---
GitHub: https://github.com/NixOS/nixpkgs/pull/500419
base-commit: 5907801284cd12cc2173a9727741a9044a0b4f08
