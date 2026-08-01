From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] modular-services: only emit ExecReload when there is a reload command
Date: Sat, 01 Aug 2026 11:31:16 +0000
Message-ID: <548052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548052
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes `nix-build -A nixosTests.php85.fpm-modular`, reported broken at https://github.com/NixOS/nixpkgs/pull/535695#issuecomment-5148036579:
```
error: The option `containers.machine.systemd.services.php-fpm.serviceConfig.ExecReload' has conflicting definition values:
- In `nixos/modules/system/service/systemd/service.nix, via option ...system.services.php-fpm.systemd.services.""': ""
- In `nixos/modules/system/service/systemd/service.nix, via option ...system.services.php-fpm.systemd.services.""': "/nix/store/...-coreutils-9.11/bin/kill -USR2 $MAINPID"
```
This happened since `ExecReload` commands would be emitted even when missing, making modular service actually setting `ExecReload` explicitly fail to evaluate as a duplicate definition.

Assisted-by: Claude:claude-opus-5

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
    - `nix-build -A nixosTests.php85.fpm-modular` (fails to evaluate on `master`)
    - `nix-build -A nixosTests.php85.ghostunnel-modular`
    - `nix-build -A nixosTests.php85.snid`
    - `nix-build -A nixosTests.system-services-compliance`
    - `nix-build -A nixosTests.modularService`
    - `(cd nixos/; nix-build release.nix -A manual.x86_64-linux)`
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/548052
base-commit: 420888b3c7375161923bad633d70261372c73467
