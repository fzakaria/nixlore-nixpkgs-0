From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibrePlugins: init
Date: Sat, 07 Feb 2026 19:33:37 +0000
Message-ID: <481145.c3865151803@nixpkgs.nixlore.dev>
In-Reply-To: <481145@nixpkgs.nixlore.dev>
References: <481145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481145#issuecomment-3865151803
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This turned out to be much more complicated than I expected.

Plugins cannot be just placed as zips in `~/.config/calibre/plugins`, as they also need to be in `~/.config/calibre/customize.py.json`, which looks like this:
```json
{
  "disabled_plugins": {
    "__class__": "set",
    "__value__": []
  },
  "enabled_plugins": {
    "__class__": "set",
    "__value__": []
  },
  "filetype_mapping": {},
  "plugin_customization": {},
  "plugins": {
    "Find Duplicates": "/home/perchun/.config/calibre/plugins/Find Duplicates.zip"
  }
}
```
I think it does have some configuration inside it, so this is not a file we can make immutable. Also, the home-manager module expects not just zip files, but `$out/Find Duplicates/Find Duplicates.zip` for some reason. Here is a home-manager module that works with my code in this PR:

home-manager module
```nix
{
  lib,
  pkgs,
  config,
  ...
}:
let
  inherit (lib)
    types
    mkIf
    mkEnableOption
    mkPackageOption
    mkOption
    ;

  cfg = config.programs.calibre;
in
{
  meta.maintainers = with lib.hm.maintainers; [ aguirre-matteo ];
  options.programs.calibre = {
    enable = mkEnableOption "calibre";
    package = mkPackageOption pkgs "calibre" { nullable = true; };
    plugins = mkOption {
      type = with types; listOf package;
      default = [ ];
      description = "List of plugins to install for calibre";
      example = lib.literalExpression ''
        with pkgs.calibrePlugins; [
          KFX-Input
          Find-Duplicates
          Kindle-Collections
        ];
      '';
    };
  };

  config = mkIf cfg.enable {
    home.packages = mkIf (cfg.package != null) [ cfg.package ];
    xdg.configFile = mkIf (cfg.plugins != [ ]) (
      builtins.listToAttrs (
        lib.map (
          plugin: lib.nameValuePair "calibre/plugins/${plugin.file-name}" { source = plugin; }
        ) cfg.plugins
      )
    );
  };
}
```
Initially, I also didn't realize the fact that some plugins have runtime dependencies, and it is not as easy as just doing a fetchzip. If someone wants to continue my work, they are free to do so. I can co-maintain `calibrePlugins`, but I do not use calibre personally (feel free to ping me for a review, though).
