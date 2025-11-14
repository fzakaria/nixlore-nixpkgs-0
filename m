From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uptime-kuma: 1.23.16 -> 2.0.2
Date: Fri, 14 Nov 2025 11:52:50 +0000
Message-ID: <455928.rc2527233307@nixpkgs.nixlore.dev>
In-Reply-To: <455928.patch.d4cb2eb133fe@nixpkgs.nixlore.dev>
References: <455928@nixpkgs.nixlore.dev> <455928.patch.d4cb2eb133fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455928#discussion_r2527233307
X-GitHub-Login: diogotcorreia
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
> +        default = if lib.versionOlder stateVersion "25.11" then pkgs.uptime-kuma_1 else pkgs.uptime-kuma_2;
> +        defaultText = lib.literalExpression ''if lib.versionOlder stateVersion "25.11" then pkgs.uptime-kuma_1 else pkgs.uptime-kuma_2'';
> +      };

I have `pkgs.uptime-kuma_1` here but we probably want `pkgs.uptime-kuma` so that the eval warning is triggered 🤔 Otherwise people might not upgrade by 26.05.
Will change
