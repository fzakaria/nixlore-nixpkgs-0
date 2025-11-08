From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_audiolib: fix build on darwin
Date: Sat, 08 Nov 2025 18:24:06 +0000
Message-ID: <459827.rc2507055923@nixpkgs.nixlore.dev>
In-Reply-To: <459827.patch.1478dc2ae23d@nixpkgs.nixlore.dev>
References: <459827@nixpkgs.nixlore.dev> <459827.patch.1478dc2ae23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459827#discussion_r2507055923
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_audiolib/package.nix b/pkgs/by-name/sd/SDL_audiolib/package.nix
> @@ -29,10 +30,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # pre-packaged fmt library not working on darwin
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +        # Remove the bundled fmt directory
> +        rm -rf 3rdparty/fmt
> +
> +        # Patch CMakeLists.txt to skip adding bundled fmt when USE_SYSTEM_FMT is true
> +        substituteInPlace CMakeLists.txt \
> +          --replace 'add_bundled_fmtlib()' 'if(NOT USE_SYSTEM_FMT)

```suggestion
          --replace-fail 'add_bundled_fmtlib()' 'if(NOT USE_SYSTEM_FMT)
```
