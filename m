From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uptime-kuma: 1.23.16 -> 2.0.2
Date: Mon, 17 Nov 2025 18:39:09 +0000
Message-ID: <455928.rc2535147799@nixpkgs.nixlore.dev>
In-Reply-To: <455928.patch.d4cb2eb133fe@nixpkgs.nixlore.dev>
References: <455928@nixpkgs.nixlore.dev> <455928.patch.d4cb2eb133fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455928#discussion_r2535147799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/uptime-kuma.nix b/nixos/modules/services/monitoring/uptime-kuma.nix
> @@ -15,7 +17,10 @@ in
>      services.uptime-kuma = {
>        enable = lib.mkEnableOption "Uptime Kuma, this assumes a reverse proxy to be set";
>  
> -      package = lib.mkPackageOption pkgs "uptime-kuma" { };
> +      package = lib.mkPackageOption pkgs "uptime-kuma" { } // {
> +        default = if lib.versionOlder stateVersion "25.11" then pkgs.uptime-kuma else pkgs.uptime-kuma_2;
> +        defaultText = lib.literalExpression ''if lib.versionOlder stateVersion "25.11" then pkgs.uptime-kuma else pkgs.uptime-kuma_2'';

```suggestion
        defaultText = lib.literalExpression ''if lib.versionOlder config.system.stateVersion "25.11" then pkgs.uptime-kuma else pkgs.uptime-kuma_2'';
```
