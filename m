From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Thu, 28 Aug 2025 12:04:40 +0000
Message-ID: <431756.rc2307198596@nixpkgs.nixlore.dev>
In-Reply-To: <431756.rc2270610503@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.rc2270610503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2307198596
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

> I suspect all of these list concats are here, in this logic, and most could be removed through judicious refactors of logic.

But I strictly reduced the overall number of concats here: it was 3 for all derivations, and even before `defaultConfigurePlatformsFlags` it remained 3, with this optimisation, it's only 3 for ~100 or so packages that set `configurePlatforms`. All this means that I missed some list concats somewhere, but not here...
