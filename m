From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] meshtasticd: build from source, nixos/meshtastic: init
Date: Sun, 30 Nov 2025 09:12:39 +0000
Message-ID: <466509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466509
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## To build and test it

Nix:
```shell
nix-build -I nixpkgs=https://github.com/drupol/nixpkgs/archive/push-wlqrwpmskyvt.tar.gz '<nixpkgs>' -p meshtasticd`
./result/bin/meshtasticd
```
Build it with default config
```shell
nix-build -I nixpkgs=https://github.com/drupol/nixpkgs/archive/push-wlqrwpmskyvt.tar.gz --expr "let pkgs = import <nixpkgs> {}; in (pkgs.meshtasticd.overrideAttrs ({enableDefaultConfig = true;}))"
./result/bin/meshtasticd
```
Nix with experimental command line and flake features
```shell
nix shell github:drupol/nixpkgs/push-wlqrwpmskyvt#meshtasticd
```
or
```shell
nix run github:drupol/nixpkgs/push-wlqrwpmskyvt#meshtasticd
```
## To play with the UI

1. Create a `config.yaml` file:
  ```yaml
  Lora:
    Module: sim
    DIO2_AS_RF_SWITCH: false
    spiSpeed: 2000000
  General:
    MaxNodes: 200
    MaxMessageQueue: 100
    MACAddressSource: eth0
  Display:
    Panel: X11
    Width: 480
    Height: 480
  ```
2. Run
  ```shell
  nix-shell -I nixpkgs=https://github.com/drupol/nixpkgs/archive/push-wlqrwpmskyvt.tar.gz '<nixpkgs>' -p meshtasticd --run "meshtasticd --config=config.yaml"
  ```
## To run the NixOS tests
```shell
nix-build -A nixosTests.meshtasticd
```
Resources:
- https://github.com/flathub/org.meshtastic.meshtasticd/blob/master/org.meshtastic.meshtasticd.yaml
- https://github.com/meshtastic/firmware/blob/develop/Dockerfile

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/466509
base-commit: de7d968f0f248bc090a5a4c06424b22d4be68949
