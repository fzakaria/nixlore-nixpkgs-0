From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] {qt6.qtbase,ibus}: systemd -> systemdLibs
Date: Sun, 01 Nov 2026 13:15:07 +0000
Message-ID: <581752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581752
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ibusMinimal` is only used in sdl3 for closure size reasons. Pulling in systemd there is stupid, especially because it only is required to enable systemd services: https://github.com/ibus/ibus/blob/d464316d9b9613005c5573a010fec7f9b40b93b6/meson.build#L261-L272

Whatever they are doing upstream is stupid, requiring systemd libraries to be available *to install service files* is ridiculous. In minimal ibus we can even get away with disabling systemd services completely, in the fat ibus we switch to `systemdLibs` to make meson happy. Also move the vala deps out of minimal ibus, they were entirely unused. cc @NixOS/sdl for `ibusMinimal` changes, but this should be fine here.

Also switch `qt6.qtbase` to `systemdLibs`. This resulted in any qt app having a dep on the fat systemd. cc @K900

Motivation: After #569853, the plan is to eventually make `systemd` superfluous, with its role being split between `systemdLibs` and kernel-bound `linuxPackages.systemd`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581752
base-commit: 7976810e45213102e4bd9d8e72efc460f9d266e3
