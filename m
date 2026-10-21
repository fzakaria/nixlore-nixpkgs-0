From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/31] Cosmic stable 1.11.0
Date: Wed, 21 Oct 2026 20:53:12 +0000
Message-ID: <577012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577012
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who want to try early
Here's a nix overlay that can be used to have the latest packages from this pull request in your own system, letting you experience the latest packages.

Please read carefully the following warnings before applying the overlay in your own system

- While upstream changes are tested by System76, with this overlay you are using untested packages, which could be missing a few changes we need to do on our side to fix
- If there's an update to this pr, be sure to update the `rev` and `hash` values inside `fetchFromGitHub`.

Now here's the overlay, have fun compiling those packages!
```nix
nixpkgs.overlays = [
        (
          final: prev:
          let
            src = prev.fetchFromGitHub {
              owner = "salva09";
              repo = "nixpkgs";
              rev = "5b28cd82dda00d6a377975ebed486dc15f50837c";
              hash = "sha256-FZjcp56ER/VFlObtmO8Bn2B8j3Z+TbmnHJAqHlPE0V8=";
            };

            byName = name: "${src}/pkgs/by-name/${builtins.substring 0 2 name}/${name}/package.nix";

            pkgNames = [
              "cosmic-applets"
              "cosmic-app-library"
              "cosmic-bg"
              "cosmic-comp"
              "cosmic-edit"
              "cosmic-files"
              "cosmic-greeter"
              "cosmic-icons"
              "cosmic-idle"
              "cosmic-initial-setup"
              "cosmic-launcher"
              "cosmic-notifications"
              "cosmic-osd"
              "cosmic-osk"
              "cosmic-panel"
              "cosmic-player"
              "cosmic-randr"
              "cosmic-screenshot"
              "cosmic-session"
              "cosmic-settings"
              "cosmic-settings-daemon"
              "cosmic-store"
              "cosmic-term"
              "cosmic-viewer"
              "cosmic-wallpapers"
              "cosmic-workspaces-epoch"
              "xdg-desktop-portal-cosmic"
              "cosmic-protocols"
              "cosmic-monitor"
            ];
          in
          prev.lib.genAttrs pkgNames (
            name:
            (final.callPackage (byName name) { }).overrideAttrs (_: {
              doCheck = false;
            })
          )
        )
      ];
```
## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577012
base-commit: 4b8c7c25a602698e41cd390fbc1e9d80ba286662
