From: "parthiv-krishna" <parthiv-krishna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/homepage-dashboard: Allow multiple environmentFiles
Date: Tue, 20 Jan 2026 06:42:57 +0000
Message-ID: <471565.rc2706971284@nixpkgs.nixlore.dev>
In-Reply-To: <471565.rc2706864319@nixpkgs.nixlore.dev>
References: <471565@nixpkgs.nixlore.dev> <471565.rc2706864319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471565#discussion_r2706971284
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -41,18 +49,18 @@ in
>          '';
>        };
>  
> -      environmentFile = lib.mkOption {
> -        type = lib.types.str;
> +      environmentFiles = lib.mkOption {
> +        type = lib.types.listOf lib.types.str;

Ah got it, just saw that it was `str` before. But yes let's change it to `path`. Thank you
