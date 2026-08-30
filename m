From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: fix build with gdal 3.13
Date: Sun, 30 Aug 2026 21:16:33 +0000
Message-ID: <557530.rc3890556460@nixpkgs.nixlore.dev>
In-Reply-To: <557530.rc3890349827@nixpkgs.nixlore.dev>
References: <557530@nixpkgs.nixlore.dev> <557530.rc3890349827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557530#discussion_r3890556460
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -249,6 +249,18 @@ stdenv.mkDerivation (finalAttrs: {
>    # See https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/issues/2484.
>    + ''
>      sed -i '/#include "vcl_compiler.h"/a #include "vcl_legacy_aliases.h"' Modules/Core/Mosaic/include/otbMosaicFunctors.h
> +  ''
> +  # GDAL >= 3.13 returns CSLConstList from GDALGetMetadata, which no longer

Hi @sikmir !

I checked, seems like the related issue already exists in upstream [c.f](https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/work_items/2549). I probably assume this patch would be needed unless GDAL is bumped to 3.13 in upstream [c.f](https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/SuperBuild/CMake/External_gdal.cmake?ref_type=heads#L27).
