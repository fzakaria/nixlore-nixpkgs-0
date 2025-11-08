From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_audiolib: fix build on darwin
Date: Sat, 08 Nov 2025 20:09:20 +0000
Message-ID: <459827.rc2507101583@nixpkgs.nixlore.dev>
In-Reply-To: <459827.rc2507093181@nixpkgs.nixlore.dev>
References: <459827@nixpkgs.nixlore.dev> <459827.rc2507093181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459827#discussion_r2507101583
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_audiolib/package.nix b/pkgs/by-name/sd/SDL_audiolib/package.nix
> @@ -29,10 +30,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    strictDeps = true;
>  
> +  postPatch = ''
> +    # Remove the bundled fmt directory
> +    rm -rf 3rdparty/fmt
> +
> +    # Patch CMakeLists.txt to skip adding bundled fmt when USE_SYSTEM_FMT is true

it's not strictly system, but I've reworded to reflect the changes.
