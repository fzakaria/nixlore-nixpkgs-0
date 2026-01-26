From: "rachitvrma" <rachitvrma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprtoolkit: hyprtoolkit binary is missing
Date: Mon, 26 Jan 2026 18:29:20 +0000
Message-ID: <483620.c3801080148@nixpkgs.nixlore.dev>
In-Reply-To: <483620@nixpkgs.nixlore.dev>
References: <483620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483620#issuecomment-3801080148
X-GitHub-Login: rachitvrma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a module for it, to configure `~/.config/hypr/hyprtoolkit.conf` using your hyprland module:
```
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.wayland.windowManager.hyprland.hyprtoolkit;
in
{
  options.wayland.windowManager.hyprland.hyprtoolkit = {
    package = lib.mkPackageOption pkgs "hyprtoolkit" {
      nullable = true;
      extraDescription = "Hyprland packages it by default, it can be left null";
    };

    settings = lib.mkOption {
      type =
        with lib.types;
        let
          valueType =
            nullOr (oneOf [
              bool
              int
              float
              str
              path
              (attrsOf valueType)
              (listOf valueType)
            ])
            // {
              description = "Hyprtoolkit configuration value";
            };
        in

        valueType;
      default = { };
      example = lib.literalExpression ''
        background = "0xFF181818";
        base = "0xFF202020";
        text = "0xFF00FFCC";
        font_family = "Sans Serif";
      '';
      description = ''
        Hyprtoolkit configuration written in Nix.Entries with the same key should
        be written as lists. Variables' and colors' names should be quoted. See
        <https://wiki.hypr.land/Hypr-Ecosystem/hyprlock/> for more examples.
      '';
    };
  };

  config = lib.mkIf config.wayland.windowManager.hyprland.enable {
    home.packages = lib.mkIf (cfg.package != null) [ cfg.package ];

    xdg.configFile."hypr/hyprtoolkit.conf" =
      let
        shouldGenerate = cfg.settings != { };
      in
      lib.mkIf shouldGenerate {
        text = lib.optionalString (cfg.settings != { }) (
          lib.hm.generators.toHyprconf {
            attrs = cfg.settings;
          }
        );
      };
  };
}
```
It's not really complete, but maybe a stylix integration can be accomplished.
