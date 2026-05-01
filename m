From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc/using/configuration: document NIXPKGS_CONFIG lookup order
Date: Fri, 01 May 2026 02:03:51 +0000
Message-ID: <515272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515272
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

The `NIXPKGS_CONFIG` environment variable, and the system-wide `/etc/nix/nixpkgs-config.nix` path NixOS sets it to, are not currently described in the Nixpkgs manual; the [Global configuration](https://nixos.org/manual/nixpkgs/stable/#chap-packageconfig) chapter only mentions `~/.config/nixpkgs/config.nix`. The mechanism is implemented at `pkgs/top-level/impure.nix:25-40` and the NixOS env var is set at `nixos/modules/programs/environment.nix:18`. This adds one paragraph documenting the lookup order, the NixOS-specific default, and the (potentially surprising) fact that NixOS does not generate `/etc/nix/nixpkgs-config.nix` itself — `nixpkgs.config` only configures the system Nixpkgs evaluation, not user-level Nix tools.

Closes #28085.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/515272
base-commit: c4a865fabc76e30ae3f3f533664ccbbe9a90c76d
