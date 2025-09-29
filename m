From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: `withAddons` causes spurious config update warnings
Date: Mon, 29 Sep 2025 15:14:20 +0000
Message-ID: <447179.c3347579730@nixpkgs.nixlore.dev>
In-Reply-To: <447179@nixpkgs.nixlore.dev>
References: <447179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447179#issuecomment-3347579730
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my home-manager config, is there anything wrong with it?:

```nix
{
  pkgs,
  lib,
  ...
}:
{
  programs.anki = {
    enable = true;
    style = "native";
    addons = with pkgs.ankiAddons; [
      (recolor.withConfig {
        config =
          lib.importJSON "${pkgs.ankiAddons.recolor}/share/anki/addons/recolor/themes/(dark) Catppuccin Mocha.json";
      })
    ];
  };
}
```
