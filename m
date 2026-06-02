From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brlcad: reduce bext source size
Date: Tue, 02 Jun 2026 21:05:08 +0000
Message-ID: <527198.rc3344414822@nixpkgs.nixlore.dev>
In-Reply-To: <527198.patch.3527189bd9d7@nixpkgs.nixlore.dev>
References: <527198@nixpkgs.nixlore.dev> <527198.patch.3527189bd9d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527198#discussion_r3344414822
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brlcad/package.nix b/pkgs/by-name/br/brlcad/package.nix
> @@ -46,8 +46,17 @@ let
> [...]
> +      # remove unneeded subprojects to reduce NAR size
> +      for name in appleseed astyle boost clipper2 deflate eigen embree expat flexbison fmt gdal geogram \
> +        gte icu ispc jpeg lief llvm lmdb lz4 minizip-ng mmesh ncurses netpbm onetbb opencolorio opencv \
> +        openexr openimageio openmesh osl ospray patchelf plief png poissonrecon proj pugixml pystring qt \
> +        rkcommon sqlite3 stepcode tiff tinygltf xerces-c xmltools yaml-cpp zstd; do
> +        rm -r $out/$name
> +      done
> +    '';

```suggestion
    # remove unneeded subprojects to reduce NAR size
    postFetch = let
      subprojectsToRemove = toString [
        "appleseed"
        "astyle"
        "boost"
        "clipper2"
        "deflate"
        "eigen"
        "embree"
        "expat"
        "flexbison"
        "fmt"
        "gdal"
        "geogram"
        "gte"
        "icu"
        "ispc"
        "jpeg"
        "lief"
        "llvm"
        "lmdb"
        "lz4"
        "minizip-ng"
        "mmesh"
        "ncurses"
        "netpbm"
        "onetbb"
        "opencolorio"
        "opencv"
        "openexr"
        "openimageio"
        "openmesh"
        "osl"
        "ospray"
        "patchelf"
        "plief"
        "png"
        "poissonrecon"
        "proj"
        "pugixml"
        "pystring"
        "qt"
        "rkcommon"
        "sqlite3"
        "stepcode"
        "tiff"
        "tinygltf"
        "xerces-c"
        "xmltools"
        "yaml-cpp"
        "zstd"
      ];
    in '' 
      for name in ${subprojectsToRemove}; do
        rm -r $out/$name
      done
    '';
```
