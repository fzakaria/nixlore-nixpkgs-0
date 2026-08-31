From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: fix build with gdal 3.13
Date: Mon, 31 Aug 2026 05:49:46 +0000
Message-ID: <557530.rc3892018736@nixpkgs.nixlore.dev>
In-Reply-To: <557530.patch.aa20ad2f1a14@nixpkgs.nixlore.dev>
References: <557530@nixpkgs.nixlore.dev> <557530.patch.aa20ad2f1a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557530#discussion_r3892018736
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -249,6 +249,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    substituteInPlace Modules/ThirdParty/GDAL/gdalCreateTest.cxx Modules/ThirdParty/GDAL/gdalCreateCopyTest.cxx \
> +      --replace-fail "char **papszMetadata;" "CSLConstList papszMetadata;"
> +    substituteInPlace Modules/Core/Metadata/src/otbCosmoImageMetadataInterface.cxx Modules/Core/IO/IOGDAL/src/otbGDALImageIO.cxx \
> +      --replace-fail "char** papszMetadata = dataset->GetMetadata(nullptr);" "CSLConstList papszMetadata = dataset->GetMetadata(nullptr);"
> +    substituteInPlace Modules/Core/IO/IOGDAL/src/otbGDALImageIO.cxx \
> +      --replace-fail "char** papszMetadata;" "CSLConstList papszMetadata;"
> +    substituteInPlace Modules/Core/IO/IOGDAL/test/otbGDALImageIOTestWriteMetadata.cxx \
> +      --replace-fail "char**      papszMetadata;" "CSLConstList papszMetadata;"

Could you please add it as a separate .patch file? It would be cleaner. With reference to https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/work_items/2549
