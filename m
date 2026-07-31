From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Fri, 31 Jul 2026 23:44:17 +0000
Message-ID: <442904.rc3693962308@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r3693962308
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,911 @@
> [...]
> +      example = "/run/secrets/portmaster-secrets.json";
> +      description = ''
> +        Sensitive global settings JSON file merged last into runtime
> +        {file}`config.json`, keeping secret values out of the Nix store.
> +      '';
> +    };
> +
> +    managedProfiles = mkOption {

#### First Suggestion

Rename "managedProfiles" to "profiles".

---

#### Second Suggestion

I think it would be better to allow multiple packages by making `profiles.<name>.packages` a list. For example:
```nix
{
  config.services.portmaster.profiles."Music Player Daemon" = {
    packages = [
      pkgs.mpd
      pkgs.mpd-mpris
      pkgs.mpc
      pkgs.ncmpcpp
      pkgs.inori
      {
        package = pkgs.plattenalbum;
        type = "cmdline";
        strictHead = false; # Python runtime.
      }
    ];
    config = {
      filter = {
        defaultAction = "block";
        endpoints = [ "+ localhost tcp/6600" ];
        serviceEndpoints = [ "+ localhost tcp/6600" ];
      };
    };
  };
}
```
The `packages` option can be of type `listOf (either package (attrsOf packageMatch))` where `packageMatch` has:
- `package` -- the package itself
- `type`
- `base` -- I think a better name for it is "storeName", "base" is kinda confusing.
- `root` -- this also can be renamed to "path" or "directory"
- `name`
- `wrapped`
- `strictHead`
- `strictLast`

---

#### Third suggestion

Simplify profiles by removing `identity` and `extraFingerprints` options. A profile must have at least one of `packages` or `fingerprints` options not empty. Both of them can be defined at once and will be merged together. For example:
```nix
{
  config.services.portmaster.profiles."Video Games" = let
    inherit (config.home-manager.users.edolstra.xdg) dataHome;
  in {
    packages = [
      {
        package = pkgs.lutirs;
        type = "cmdline";
        storeName = "lutris-unwrapped-[0-9.]+";
        strictHead = false; # Python runtime.
      }
      {
        package = pkgs.umu-launcher;
        type = "cmdline";
        storeName = "python3[0-9.]*-umu-launcher-unwrapped-[0-9.]+";
        strictHead = false; # Python runtime.
        strictLast = false; # CLI arguments.
      }
      pkgs.winetricks
    ];
    fingerprints = [
      {
        type = "path";
        operation = "regex";
        value = "^${dataHome}/lutris/runners/.+/wine[a-z0-9-]+";
      }
      {
        type = "path";
        operation = "regex";
        value = "^${dataHome}/lutris/runtime/.+";
      }
      {
        type = "path";
        operation = "regex";
        value = "^${dataHome}/Steam/.+/steam[a-z0-9-]*$";
      }
      {
        type = "path";
        operation = "regex";
        value = "^${dataHome}/Steam/.+/gameoverlayui$";
      }
      {
        type = "path";
        operation = "regex";
        value = "^${dataHome}/Steam/compatibilitytools.d/.+/wine[a-z0-9-]*";
      }
      {
        type = "path";
        operation = "regex";
        value = "/mnt/z/steam/steamapps/common/Proton.*/.+/wine[a-z0-9-]*";
      }
    ];
    settings.filter = {
      defaultAction = "allow";
      endpoints = [ "- lan" ];
    };
  };
}
```
