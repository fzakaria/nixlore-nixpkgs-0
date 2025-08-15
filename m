From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/fw-fanctrl: support decimal temperature values
Date: Fri, 15 Aug 2025 13:34:24 +0000
Message-ID: <433987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433987
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fw-fanctrl JSON schema accepts temperature values as numbers with up to 2 decimal places (e.g., 34.56), but the NixOS module only accepted integers. This change adds support for decimal temperatures while avoiding floating-point precision issues.

The schema definition is at https://github.com/TamtamHero/fw-fanctrl/blob/50663b1dcef0e62655292f07950b50b1d63726a0/src/fw_fanctrl/_resources/config.schema.json

## Things done

I've tested the PR with my own full nixos config and this PR cherry-picked to nixos-unstable, and with the following snippet, that avoids the need to write a full config:
```bash
nix-instantiate --eval -E '
let
  pkgs = import <nixpkgs> {};
  lib = pkgs.lib;

  testConfig = {
    hardware.fw-fanctrl.enable = false;
    hardware.fw-fanctrl.config = {
      strategies.test = {
        fanSpeedUpdateFrequency = 5;
        movingAverageInterval = 30;
        speedCurve = [
          { temp = 0; speed = 0; }        # Integer
          { temp = "34.56"; speed = 25; } # Decimal string
          { temp = 55; speed = 50; }      # Integer
          { temp = "75.5"; speed = 75; }  # Decimal string
          { temp = 100; speed = 100; }    # Integer
        ];
      };
    };
  };

  eval = lib.evalModules {
    modules = [
      ./nixos/modules/hardware/fw-fanctrl.nix
      testConfig
      {
        options = {
          environment = lib.mkOption { default = {}; };
          systemd = lib.mkOption { default = {}; };
          meta = lib.mkOption { default = {}; };
        };
        config._module.args.pkgs = pkgs;
      }
    ];
  };

in
  builtins.toJSON eval.config.hardware.fw-fanctrl.config.strategies.test.speedCurve
'
```
The important part is, that the temperature values are coerced to floats.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/433987
base-commit: 42d12482bed0d4ff48bedbaedae1faec10231d96
