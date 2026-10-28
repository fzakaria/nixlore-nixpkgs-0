From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.uix: init
Date: Wed, 28 Oct 2026 15:14:32 +0000
Message-ID: <577766.rc4402383328@nixpkgs.nixlore.dev>
In-Reply-To: <577766.rc4402339038@nixpkgs.nixlore.dev>
References: <577766@nixpkgs.nixlore.dev> <577766.rc4402339038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577766#discussion_r4402383328
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6996,6 +6996,9 @@ with pkgs;
>          inherit callPackage;
>          directory = ../servers/home-assistant/custom-lovelace-modules;
>        }
> +      // lib.optionalAttrs config.allowAliases {
> +        card-mod = throw "home-assistant-custom-lovelace-modules.card-mod has been removed in favor of its successor UIX. Remove it from `services.home-assistant.customLovelaceModules` and add `home-assistant-custom-components.uix` to `services.home-assistant.customComponents` instead; existing `card_mod:` configuration keeps working."; # Added 2026-10-23
> +      }

I built it for nginxModules like this, so the aliases file can live close the packages.

```nix
  nginxModules = recurseIntoAttrs (
    lib.makeExtensible (
      self:
      let
        packages = lib.packagesFromDirectoryRecursive {
          inherit callPackage;
          directory = ../servers/http/nginx/modules;
        };

        aliases = import ../servers/http/nginx/module-aliases.nix self;
      in
      packages // (lib.optionalAttrs config.allowAliases aliases)
```
