From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Fri, 22 Aug 2025 15:56:35 +0000
Message-ID: <431756.rc2294110145@nixpkgs.nixlore.dev>
In-Reply-To: <431756.rc2270610503@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.rc2270610503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2294110145
X-GitHub-Login: philiptaron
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

In this case, because the logic is so mutated in this PR, and there was this line in the headmatter:

>  For some reason lists concats go 14% up, but defaultConfigurePlatformsFlags optimisation removes ~7% of them.

I suspect all of these list concats are here, in this logic, and most could be removed through judicious refactors of logic.

That's why I was nudging for something like this truth table be extracted into a set of Nix expressions and used in this PR, to make it be even more a Pareto improvement.
