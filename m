From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Fri, 22 Aug 2025 13:09:16 +0000
Message-ID: <431756.rc2293692692@nixpkgs.nixlore.dev>
In-Reply-To: <431756.rc2270316861@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.rc2270316861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2293692692
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -173,6 +173,83 @@ let
> [...]
> +  #
> +  # TODO(@Ericson2314): Make [ "build" "host" ] always the default / resolve #87909
> +  defaultConfigurePlatforms =
> +    optionals (hostPlatform != buildPlatform || config.configurePlatformsByDefault)
> +      [
> +        "build"
> +        "host"
> +      ];

Yes, that's correct.
