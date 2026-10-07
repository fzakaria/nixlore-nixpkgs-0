From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio: modernize, simplify, and remove unused dependency
Date: Wed, 07 Oct 2026 15:19:34 +0000
Message-ID: <571327.rc4208632416@nixpkgs.nixlore.dev>
In-Reply-To: <571327.patch.c72983ba1c29@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev> <571327.patch.c72983ba1c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327#discussion_r4208632416
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -315,43 +315,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        # satisfied, let only our cmakeFlags decide.
> -        (lib.cmakeBool "ENABLE_DEFAULT" false)
> -      else
> -        (lib.cmakeBool "ENABLE_${info.cmakeEnableFlag}" (hasFeature feat))
> -    )
> -  ) featuresInfo;
> +    feat: info: lib.cmakeBool "ENABLE_${info.cmakeEnableFlag}" (hasFeature feat)
> +  ) (removeAttrs featuresInfo [ "basic" ]);

I slightly liked the previous way of constructing the cmake flags...
