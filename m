From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Mon, 22 Sep 2025 13:04:26 +0000
Message-ID: <445120.rc2368290275@nixpkgs.nixlore.dev>
In-Reply-To: <445120.patch.8496210f3d38@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev> <445120.patch.8496210f3d38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#discussion_r2368290275
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/idris2.nix b/pkgs/development/compilers/idris2/idris2.nix
> @@ -102,18 +103,23 @@ stdenv.mkDerivation rec {
> [...]
>      maintainers = with lib.maintainers; [
>        fabianhjr
>        wchresta
>        mattpolzin
> +      RossSmyth
>      ];
> -    inherit (chez.meta) platforms;
> +    platforms = lib.platforms.all;

It can't support a platform chez scheme does not support (if built with chez scheme, which is currently the most well known and invested in chez implementation with which to bootstrap the compiler).
