From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Fri, 22 Aug 2025 13:30:20 +0000
Message-ID: <431756.rc2293748360@nixpkgs.nixlore.dev>
In-Reply-To: <431756.rc2270610503@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.rc2270610503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2293748360
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -544,9 +600,14 @@ let
>              # This parameter is sometimes a string, sometimes null, and sometimes a list, yuck
>              configureFlags =
>                configureFlags
> -              ++ optional (elem "build" configurePlatforms) "--build=${stdenv.buildPlatform.config}"
> -              ++ optional (elem "host" configurePlatforms) "--host=${stdenv.hostPlatform.config}"
> -              ++ optional (elem "target" configurePlatforms) "--target=${stdenv.targetPlatform.config}";
> +              ++ (

> Do `elem "target"` logic on the platforms

Note that we'll need to do this logic for all variants, not just for `"target"`.
I also wonder if this `elem` logic could be replaced with one `concatMap` instead. It might change the order of arguments in some cases not present in Nixpkgs.
Overall I'd prefer to do this optimisation separately to see its effect in isolation.
