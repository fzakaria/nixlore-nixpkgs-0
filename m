From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: Remove explicit references to split outputs
Date: Mon, 20 Jul 2026 17:48:03 +0000
Message-ID: <543700.rc3616364236@nixpkgs.nixlore.dev>
In-Reply-To: <543700.rc3615336645@nixpkgs.nixlore.dev>
References: <543700@nixpkgs.nixlore.dev> <543700.rc3615336645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543700#discussion_r3616364236
X-GitHub-Login: Kupac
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

Ah, I probably overdid it. We don't _have_ to do this, maybe it also increases the closure size.

BTW, how do you check the number of rebuilds? Just FMI
