From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtabmap: split dev output
Date: Thu, 01 Oct 2026 14:16:16 +0000
Message-ID: <569009.rc4156430263@nixpkgs.nixlore.dev>
In-Reply-To: <569009.patch.918596c8d394@nixpkgs.nixlore.dev>
References: <569009@nixpkgs.nixlore.dev> <569009.patch.918596c8d394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569009#discussion_r4156430263
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
> @@ -100,9 +112,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    (lib.cmakeFeature "CMAKE_INCLUDE_PATH" "${pcl'}/include/pcl-${lib.versions.majorMinor pcl'.version}")
> +    (lib.cmakeFeature "CMAKE_INCLUDE_PATH" "${lib.getDev pcl'}/include/pcl-${lib.versions.majorMinor pcl'.version}")
>    ];
>  
> +  # The CMake package records the include dirs of rtabmap's dependencies
> +  # (pcl-dev, opencv, eigen, ...), so keep it out of the runtime closure. The
> +  # exported targets name the libraries by absolute path, so they still
> +  # resolve to $out/lib from here.

Shorten
