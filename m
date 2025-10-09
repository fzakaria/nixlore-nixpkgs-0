From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toml11: only build tests when they're enabled & use system `doctest`/`nlohmann_json`
Date: Thu, 09 Oct 2025 16:10:30 +0000
Message-ID: <450200.rc2417277325@nixpkgs.nixlore.dev>
In-Reply-To: <450200.patch.e463f5829797@nixpkgs.nixlore.dev>
References: <450200@nixpkgs.nixlore.dev> <450200.patch.e463f5829797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450200#discussion_r2417277325
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toml11/package.nix b/pkgs/by-name/to/toml11/package.nix
> @@ -26,11 +27,21 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> +  # Required to use the system `doctest` over upstream's submodule
> +  postPatch = lib.optionalString finalAttrs.finalPackage.doCheck ''
> +    substituteInPlace tests/*.{c,h}pp \
> +      --replace-warn 'doctest.h' 'doctest/doctest.h'

IMO it would be safer to wrap these in double-quotes, to rely on this failing instead of a random build failure later, in case upstream were to change the include path to `doctest/doctest.h`.
