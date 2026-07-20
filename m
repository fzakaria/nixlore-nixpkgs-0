From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: Remove explicit references to split outputs
Date: Mon, 20 Jul 2026 15:10:02 +0000
Message-ID: <543700.rc3615336645@nixpkgs.nixlore.dev>
In-Reply-To: <543700.patch.82f1434ecbfa@nixpkgs.nixlore.dev>
References: <543700@nixpkgs.nixlore.dev> <543700.patch.82f1434ecbfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543700#discussion_r3615336645
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1243,33 +1243,33 @@ let
> [...]
>      ];
>      gdalraster = [ pkgs.proj ];
>      gdtools =
>        with pkgs;
>        [
>          cairo
> -        fontconfig.lib
> +        fontconfig

BTW, this one change causes 327 rebuilds.

If we restore it, it becomes 0 rebuilds.

I think we can live with it, just wanted to bring attention to it.
