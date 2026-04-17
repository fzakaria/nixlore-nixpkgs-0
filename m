From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemesh: fix build on darwin
Date: Fri, 17 Apr 2026 19:51:45 +0000
Message-ID: <509208.rc3102905492@nixpkgs.nixlore.dev>
In-Reply-To: <509208.rc3096820566@nixpkgs.nixlore.dev>
References: <509208@nixpkgs.nixlore.dev> <509208.rc3096820566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509208#discussion_r3102905492
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/schemesh/package.nix b/pkgs/by-name/sc/schemesh/package.nix
> @@ -20,6 +20,16 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-Tt3pxzti/Vv5JiP0kiplv6gOPiFU75tKoKyvpEPPztw=";
>    };
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    # https://github.com/cosmos72/schemesh/commit/696ba7c24737cd436bb4d8bfa9ec1ea517681403
> +    substituteInPlace c/dir.c --replace-fail PATH_MAX 1024
> +  '';

well, fixed
