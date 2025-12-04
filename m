From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mindustry: 152.2 -> 153, fix `buildPhase`
Date: Thu, 04 Dec 2025 15:25:26 +0000
Message-ID: <467556.rc2589523796@nixpkgs.nixlore.dev>
In-Reply-To: <467556.patch.76df57e4a6bb@nixpkgs.nixlore.dev>
References: <467556@nixpkgs.nixlore.dev> <467556.patch.76df57e4a6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467556#discussion_r2589523796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
> @@ -155,16 +155,24 @@ stdenv.mkDerivation {
> [...]
> -    patchelf backends/backend-sdl/libs/linux64/libsdl-arc*.so \
> -      --add-needed $glewlib \
> -      --add-needed $sdllib
> +    for so in backends/backend-sdl/build/Arc/backends/backend-sdl/libs/linux64/libsdl-arc*.so; do
> +      patchelf "$so" \
> +        --add-needed "$glewlib" \
> +        --add-needed "$sdllib"
> +    done

```suggestion
    patchelf backends/backend-sdl/build/Arc/backends/backend-sdl/libs/linux64/libsdl-arc*.so \
      --add-needed "$glewlib" \
      --add-needed "$sdllib"
```
