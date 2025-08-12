From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Tue, 12 Aug 2025 17:18:44 +0000
Message-ID: <431756.rc2270610503@nixpkgs.nixlore.dev>
In-Reply-To: <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2270610503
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

We can avoid this list concatenation in the common case by testing the following booleans.

1. `attrs ? configureFlags`: the derivation specified `configureFlags`
2. `attrs ? configurePlatforms`: the derivation specified `configurePlatforms`

The common case is `!attrs ? configureFlags` and `!attrs ? configurePlatforms`, which ought to just be `defaultConfigurePlatformsFlags`.

Here's the truth table that I'm thinking of.

|`attrs ? configureFlags`|`attrs ? configurePlatforms`|Meaning|Result|
|------------------------|----------------------------|-------|------|
|`false`                 |`false`                     |Defaults in every case|`defaultConfigurePlatformsFlags`|
|`false`                 |`true`                      |Non-default platforms, need to test for target|Do `elem "target"` logic on the platforms|
|`true`                  |`false`                     |Some flags are set, default platforms (other common case)|`configureFlags ++ defaultConfigurePlatformsFlags`|
|`true`                  |`true`                      |Rare case|`configureFlags` plus the elem target logic.|


What do you think?
