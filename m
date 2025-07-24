From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lunasvg, plutosvg, plutovg: Add module testers and cmake config options
Date: Thu, 24 Jul 2025 17:49:12 +0000
Message-ID: <428096.rc2229171983@nixpkgs.nixlore.dev>
In-Reply-To: <428096.rc2229037959@nixpkgs.nixlore.dev>
References: <428096@nixpkgs.nixlore.dev> <428096.rc2229037959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428096#discussion_r2229171983
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plutosvg/package.nix b/pkgs/by-name/pl/plutosvg/package.nix
> @@ -41,13 +43,26 @@ stdenv.mkDerivation (finalAttrs: {
>      ninja
>      validatePkgConfig
>    ];
> +
> +  buildInputs = lib.optional enable_freetype freetype;

I wasn't sure if it needed to be propagated or not since I checked with ldd and it is linked to the library. But I will now.
