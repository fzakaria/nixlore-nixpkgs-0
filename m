From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: Remove explicit references to split outputs
Date: Mon, 20 Jul 2026 18:23:06 +0000
Message-ID: <543700.rc3616593319@nixpkgs.nixlore.dev>
In-Reply-To: <543700.rc3615336645@nixpkgs.nixlore.dev>
References: <543700@nixpkgs.nixlore.dev> <543700.rc3615336645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543700#discussion_r3616593319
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

I ran
`nix-env -qaP -f . -A rPackages --no-name --out-path`
before and after the change
and compared the outputs via
`diff -y --suppress-common-lines before.txt after.txt | wc -l`

This only checks how many package hashes changed in the rPackages set.
So it does not count `jasp-desktop` & friends.
