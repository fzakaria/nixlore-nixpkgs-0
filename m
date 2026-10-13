From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] COSMIC Stable 1.10.0
Date: Tue, 13 Oct 2026 00:02:21 +0000
Message-ID: <572347.c6134963872@nixpkgs.nixlore.dev>
In-Reply-To: <572347@nixpkgs.nixlore.dev>
References: <572347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572347#issuecomment-6134963872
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
              rev = "c1a77c2ed8e2165817b986795b01473d03561e3c";
              hash = "sha256-jL4rbTJSp6jnx3qPN8o3n0BOUTJD1iFaLpb4bW/9VVg=";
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
