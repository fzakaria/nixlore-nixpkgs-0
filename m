From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vtk: fix build with gdal-3.13; vtk_9_6: 9.6.0 -> 9.6.2; python3Packages.vtk: drop wslink; vtk: propagate qttools;
Date: Fri, 17 Jul 2026 12:04:19 +0000
Message-ID: <537721.rc3602976361@nixpkgs.nixlore.dev>
In-Reply-To: <537721.patch.c1987d2d9132@nixpkgs.nixlore.dev>
References: <537721@nixpkgs.nixlore.dev> <537721.patch.c1987d2d9132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537721#discussion_r3602976361
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/default.nix b/pkgs/development/libraries/vtk/default.nix
> @@ -9,10 +8,16 @@ in
>    vtk_9_5 = mkVtk {
>      version = "9.5.2";
>      sourceSha256 = "sha256-zuZLmNJw/3MC2vHvE0WN/11awey0XUdyODX399ViyYk=";
> +    patches = [
> +      ./gdal-3.13-const-metadata.patch

```suggestion
      # https://gitlab.kitware.com/vtk/vtk/-/commit/2395603fdddc40c29efc64c632ae98225ca2a58e
      # compatibility with gdal 3.13. Vendored because anubis blocks the nixpkgs fetcher
      ./gdal-3.13-const-metadata.patch
```
A comment for why this patch is here and where we got it would be nice (same for the 9.6 version)
