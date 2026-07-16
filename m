From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vtk: fix build with gdal-3.13; vtk_9_6: 9.6.0 -> 9.6.2; python3Packages.vtk: drop wslink; vtk: propagate qttools;
Date: Thu, 16 Jul 2026 22:56:28 +0000
Message-ID: <537721.rc3599400899@nixpkgs.nixlore.dev>
In-Reply-To: <537721.patch.94cccf0fcd83@nixpkgs.nixlore.dev>
References: <537721@nixpkgs.nixlore.dev> <537721.patch.94cccf0fcd83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537721#discussion_r3599400899
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -219,6 +217,10 @@ stdenv.mkDerivation (finalAttrs: {
>      libx11
>      gl2ps
>    ]
> +  ++ lib.optionals ((lib.versionOlder finalAttrs.version "9.6.0") && stdenv.hostPlatform.isLinux) [

versionAtLeast?
