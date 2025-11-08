From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_audiolib: fix build on darwin
Date: Sat, 08 Nov 2025 18:23:06 +0000
Message-ID: <459827.rc2507055345@nixpkgs.nixlore.dev>
In-Reply-To: <459827.patch.1478dc2ae23d@nixpkgs.nixlore.dev>
References: <459827@nixpkgs.nixlore.dev> <459827.patch.1478dc2ae23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459827#discussion_r2507055345
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_audiolib/package.nix b/pkgs/by-name/sd/SDL_audiolib/package.nix
> @@ -49,6 +68,9 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "USE_DEC_XMP" false)
>      (lib.cmakeBool "USE_RESAMP_SOXR" false)
>      (lib.cmakeBool "USE_RESAMP_SRC" false)
> +  ]
> +  ++ lib.optionals stdenv.isDarwin [

We should do this unconditionally, unvendoring deps is a good thing for all platforms.
