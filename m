From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Tue, 12 Aug 2025 15:42:52 +0000
Message-ID: <431756.rc2270335309@nixpkgs.nixlore.dev>
In-Reply-To: <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2270335309
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -173,6 +173,83 @@ let
> [...]
> +      ];
> +  buildPlatformConfigureFlag = "--build=${buildPlatform.config}";
> +  hostPlatformConfigureFlag = "--host=${hostPlatform.config}";
> +  targetPlatformConfigureFlag = "--target=${targetPlatform.config}";
> +  defaultConfigurePlatformsFlags =
> +    optional (elem "build" defaultConfigurePlatforms) buildPlatformConfigureFlag
> +    ++ optional (elem "host" defaultConfigurePlatforms) hostPlatformConfigureFlag
> +    ++ optional (elem "target" defaultConfigurePlatforms) targetPlatformConfigureFlag;

I don't see a way for the `target` condition to be true, since (as I read it) `defaultConfigurePlatforms` will only contain `"host"` or `"build"` but never `"target"`.

I think this simplifies to:

```suggestion
  defaultConfigurePlatformsFlags = if useDefaultConfigurePlatforms then [ buildPlatformConfigureFlag hostPlatformConfigureFlag ] else [ ];
```

The code is copied and modified from a context where `configurePlatforms` might include "target" but in this context it's quite a bit simpler.
