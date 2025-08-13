From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Wed, 13 Aug 2025 12:32:08 +0000
Message-ID: <433252.rc2273313403@nixpkgs.nixlore.dev>
In-Reply-To: <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2273313403
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -51,8 +58,19 @@ stdenv.mkDerivation rec {
> [...]
> +
>    NIX_CFLAGS_COMPILE = [ "-fpermissive" ];
> -  cmakeFlags = [ "-DUSE_RAPIDJSON=ON" ];
> +  cmakeFlags = [
> +    "-DUSE_RAPIDJSON=ON"
> +  ]
> +  # BUILD_RELEASE_DISABLE_EXCEPTIONS is ON by default
> +  ++ lib.optional enableExceptions "-DBUILD_RELEASE_DISABLE_EXCEPTIONS=OFF"

make comment "enable exception handling for release builds". 
I would prefer setting `(lib.cmakeBool BUILD_RELEASE_DISABLE_EXCEPTIONS false)` and not make this an option leaved to users since this additional feature does no harm to exsiting package rely on occt. (though it will triger massive rebuild)
Some package e.g. Freecad definitely want this feature
https://wiki.freecad.org/Compile_on_Windows/tr#Compiling_Open_Cascade

On archlinux, BUILD_RELEASE_DISABLE_EXCEPTIONS is also set to OFF
https://gitlab.archlinux.org/archlinux/packaging/packages/opencascade/-/blob/main/PKGBUILD#L58

Setting BUILD_RELEASE_DISABLE_EXCEPTIONS=OFF should be a seperate commit.
