From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Fri, 22 Aug 2025 13:09:38 +0000
Message-ID: <431756.rc2293693518@nixpkgs.nixlore.dev>
In-Reply-To: <431756.rc2270335309@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.rc2270335309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2293693518
X-GitHub-Login: YorikSar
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

Done, only with `optionals` to match style.
