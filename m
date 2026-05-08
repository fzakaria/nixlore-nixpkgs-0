From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] COSMIC stable 1.0.12
Date: Fri, 08 May 2026 13:01:36 +0000
Message-ID: <517052.c4406601131@nixpkgs.nixlore.dev>
In-Reply-To: <517052@nixpkgs.nixlore.dev>
References: <517052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517052#issuecomment-4406601131
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an overlay shared by @IceDBorn (updated for this branch) for anyone interested in using and testing the latest COSMIC version.

```nix
{
  nixpkgs.overlays = [
    (
      final: prev:
      let
        src = prev.fetchFromGitHub {
          owner = "salva09";
          repo = "nixpkgs";
          rev = "9787156d30973918e9954f110a3c6b1a766cdd0e";
          hash = "sha256-RRMhCsXaH/k9taYyhNPS4YjLt4GVc1vZIh5PRX1xPZU=";
        };

        byName = name: "${src}/pkgs/by-name/${builtins.substring 0 2 name}/${name}/package.nix";

        pkgNames = [
          "cosmic-applets"
          "cosmic-applibrary"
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
          "cosmic-panel"
          "cosmic-player"
          "cosmic-randr"
          "cosmic-screenshot"
          "cosmic-session"
          "cosmic-settings"
          "cosmic-settings-daemon"
          "cosmic-store"
          "cosmic-term"
          "cosmic-wallpapers"
          "cosmic-workspaces-epoch"
          "xdg-desktop-portal-cosmic"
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
}
```
