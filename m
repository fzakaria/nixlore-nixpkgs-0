From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Tue, 12 Aug 2025 15:46:23 +0000
Message-ID: <431756.rc2270351251@nixpkgs.nixlore.dev>
In-Reply-To: <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2270351251
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -173,6 +173,83 @@ let
> [...]
> +  targetPlatformConfigureFlag = "--target=${targetPlatform.config}";
> +  defaultConfigurePlatformsFlags =
> +    optional (elem "build" defaultConfigurePlatforms) buildPlatformConfigureFlag
> +    ++ optional (elem "host" defaultConfigurePlatforms) hostPlatformConfigureFlag
> +    ++ optional (elem "target" defaultConfigurePlatforms) targetPlatformConfigureFlag;
> +
> +  # TODO(@Ericson2314): Make always true and remove / resolve #178468
> +  defaultStrictDeps = if config.strictDepsByDefault then true else hostPlatform != buildPlatform;

- https://github.com/NixOS/nixpkgs/issues/178468

Tracking issue for turning `strictDeps` on by default (thanks @trofi as always.)

Lots of work to do here, but if https://github.com/NixOS/nixpkgs-vet/issues/172 is implemented, we can ratchet our way there.
