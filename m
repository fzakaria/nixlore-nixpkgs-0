From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_audiolib: fix build on darwin
Date: Sat, 08 Nov 2025 18:26:10 +0000
Message-ID: <459827.rc2507056782@nixpkgs.nixlore.dev>
In-Reply-To: <459827.patch.1478dc2ae23d@nixpkgs.nixlore.dev>
References: <459827@nixpkgs.nixlore.dev> <459827.patch.1478dc2ae23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459827#discussion_r2507056782
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_audiolib/package.nix b/pkgs/by-name/sd/SDL_audiolib/package.nix
> @@ -29,10 +30,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        # Patch CMakeLists.txt to skip adding bundled fmt when USE_SYSTEM_FMT is true
> +        substituteInPlace CMakeLists.txt \
> +          --replace 'add_bundled_fmtlib()' 'if(NOT USE_SYSTEM_FMT)
> +        add_bundled_fmtlib()
> +    endif()
> +    if(USE_SYSTEM_FMT)
> +        find_package(fmt REQUIRED)
> +    endif()'

While this works, i'd really just prefer a patch over multiline replace, or making it not configurable and keeping the replace small...
