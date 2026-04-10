From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: synchronize config sync yamls from src into drupal state dir
Date: Fri, 10 Apr 2026 14:59:51 +0000
Message-ID: <508427.rc3065064919@nixpkgs.nixlore.dev>
In-Reply-To: <508427.rc3064739983@nixpkgs.nixlore.dev>
References: <508427@nixpkgs.nixlore.dev> <508427.rc3064739983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508427#discussion_r3065064919
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -81,6 +88,27 @@ let
>        '';
>      });
>  
> +  configSync =
> +    hostName: cfg:
> +    if cfg.configRoot != "" then

I had to go a slightly different route. The first argument to `optionalString` expects a boolean expression, so i had to do this

``` nix
  configSync =
    hostName: cfg:
    optionalString (cfg.configRoot != "") ( # Combines both into a single output
      stdenv.mkDerivation (finalAttrs: {
        pname = "drupal-config-${hostName}";
        name = "drupal-config-${hostName}";
        src = cfg.package;
        buildInputs = with pkgs; [ rsync ];

        installPhase = ''
          runHook preInstall

          mkdir -p $out/config
          rsync -a ./share/php/${cfg.package.pname}${cfg.configRoot}/* $out/config/

          runHook postInstall
        '';
      }));

```
