From: "OG-OXY" <OG-OXY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fix: use mkDefault for default values
Date: Mon, 03 Aug 2026 15:56:00 +0000
Message-ID: <548858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548858
X-GitHub-Login: OG-OXY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was trying to build with the new services.displayManager.regreet = { option and realized every setting i set that happened to not be the default was causing build conflicts and then i realized the conflict was coming from the nix store or nixpkgs repository. the build output: Ty@NixOS:~/N/Master on 🌿  [🗑️📝] ]† ❯ nh os switch .
> Building NixOS configuration
warning: Git tree '/home/ty/NixOS/Master' is dirty
evaluation warning: 'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'
evaluation warning: 'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-system-nixos-26.11.20260802.6438090'
         whose name attribute is located at «github:nixos/nixpkgs/643809054d65fdd466a63e3155b8c498cb483c04?narHash=sha256-vUfIeBEfpbAfZ5zjgIkYk7eHBeVfCYVjLbWnMkseYnk%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-nixos-26.11.20260802.6438090'
         at «github:nixos/nixpkgs/643809054d65fdd466a63e3155b8c498cb483c04?narHash=sha256-vUfIeBEfpbAfZ5zjgIkYk7eHBeVfCYVjLbWnMkseYnk%3D»/nixos/modules/system/activation/top-level.nix:63:7:
           62|       allowSubstitutes = false;
           63|       buildCommand = systemBuilder;
             |       ^
           64|

       … while evaluating the option `environment.etc."greetd/regreet.toml".source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `services.displayManager.regreet.settings.GTK.theme_name' has conflicting definition values:
       - In `/nix/store/xd1c5spp6yirhrkvrrr72k5v8bk6kwjx-source/config.nix': "Adwaita-dark"
       - In `/nix/store/2a2yjwdqfc0hrfhjpx5fny4fl5fmdgbx-source/nixos/modules/services/display-managers/regreet.nix': "Adwaita"
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
┏━ 1 Errors:
┃ error:
┃        … while calling the 'derivationStrict' builtin
┃          at «nix-internal»/derivation-internal.nix:37:12:
┃            36|
┃            37|   strict = derivationStrict drvAttrs;
┃              |            ^
┃            38|
┃
┃        … while evaluating derivation 'nixos-system-nixos-26.11.20260802.6438090'
┃          whose name attribute is located at «github:nixos/nixpkgs/643809054d65fdd466a63e3155b8c498cb483c04?narHash=sha256-vUfIeBEfpbAfZ5zjgIkYk7eHBeVfCYVjLbWnMkseYnk%3D»/pkgs/stdenv/generic/make-derivation.nix:…
┃
┃        … while evaluating attribute 'buildCommand' of derivation 'nixos-system-nixos-26.11.20260802.6438090'
┃          at «github:nixos/nixpkgs/643809054d65fdd466a63e3155b8c498cb483c04?narHash=sha256-vUfIeBEfpbAfZ5zjgIkYk7eHBeVfCYVjLbWnMkseYnk%3D»/nixos/modules/system/activation/top-level.nix:63:7:
┃            62|       allowSubstitutes = false;
┃            63|       buildCommand = systemBuilder;
┃              |       ^
┃            64|
┃
┃        … while evaluating the option `environment.etc."greetd/regreet.toml".source':
┃
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃
┃        error: The option `services.displayManager.regreet.settings.GTK.theme_name' has conflicting definition values:
┃        - In `/nix/store/xd1c5spp6yirhrkvrrr72k5v8bk6kwjx-source/config.nix': "Adwaita-dark"
┃        - In `/nix/store/2a2yjwdqfc0hrfhjpx5fny4fl5fmdgbx-source/nixos/modules/services/display-managers/regreet.nix': "Adwaita"
┃        Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 11:27:12 after 10s
Error:
   0: Failed to build configuration
   1: Command exited with status ExitStatus(Exited(1))

Location:
   crates/nh-core/src/command.rs:1044

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/548858
base-commit: 39e826aec21b0c6931bac5384dbc50eb182369bf
