From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/test-driver: fix eval with noUserModules
Date: Sun, 10 May 2026 01:13:00 +0000
Message-ID: <518544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518544
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When "non-user" modules are not placed in baseModules or extraModules (arguments of eval-config.nix), noUserModules.evalModules breaks if the options defined in those modules are consumed. In order to restore noUserModules functionality for NixOS VM (and now nspawn) tests, the modules implementing test behavior are moved to baseModules.

Among other places this fixes the `userborn-immutable-users` VM test:
```console
$ nix build github:nixos/nixpkgs/master#nixosTests.userborn-immutable-users
error:
       … while evaluating the attribute 'drvPath'
         at «github:nixos/nixpkgs/3911b8bd392062a8ce618d89bbea2a156b20473e»/lib/customisation.nix:428:7:
          427|     // {
          428|       drvPath =
             |       ^
          429|         assert condition;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating the option `driverConfigurationFile':

       … while evaluating the option `driverConfiguration.vms.machine.start_script':

       … while evaluating definitions from `/nix/store/b4m77v25r31j3n7m00wqdb4rcscjbf5y-source/nixos/lib/testing/driver-configuration.nix':

       … while evaluating the option `nodes.machine.system.systemBuilderCommands':

       … while evaluating definitions from `/nix/store/b4m77v25r31j3n7m00wqdb4rcscjbf5y-source/nixos/modules/system/activation/specialisation.nix':

       … while evaluating the option `nodes.machine.specialisation.new-generation.configuration':

       … while evaluating the option `nodes.machine.specialisation.new-generation.configuration.networking.interfaces':

       … while evaluating definitions from `/nix/store/b4m77v25r31j3n7m00wqdb4rcscjbf5y-source/nixos/lib/testing/network.nix, via option extraBaseModules':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'allInterfaces' missing
       at «github:nixos/nixpkgs/3911b8bd392062a8ce618d89bbea2a156b20473e»/nixos/lib/testing/network.nix:32:35:
           31|     let
           32|       interfaces = lib.attrValues config.virtualisation.allInterfaces;
             |                                   ^
           33|

$ nix build github:jmbaur/nixpkgs/nixos-test-no-user-modules#nixosTests.userborn-immutable-users
$ echo $?
0
```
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/518544
base-commit: e8d1b34342a8b403de743a86b12e1c43dcb80c4a
