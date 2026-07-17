From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vtk: fix build with gdal-3.13; vtk_9_6: 9.6.0 -> 9.6.2; python3Packages.vtk: drop wslink; vtk: propagate qttools;
Date: Fri, 17 Jul 2026 09:43:10 +0000
Message-ID: <537721.rc3602088244@nixpkgs.nixlore.dev>
In-Reply-To: <537721.rc3601057640@nixpkgs.nixlore.dev>
References: <537721@nixpkgs.nixlore.dev> <537721.rc3601057640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537721#discussion_r3602088244
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/default.nix b/pkgs/development/libraries/vtk/default.nix
> @@ -9,10 +9,24 @@ in
> [...]
> +    version = "9.6.2";
> +    sourceSha256 = "sha256-rtEs7BKpYJF5v2YykHAmZifKZCRKEIVqRSsqF/+wSh0=";
> +    patches = [
> +      (fetchpatch2 {
> +        name = "gdal-3.13-const-metadata";
> +        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/vtk/-/raw/f40ada914dd594276d0c7ead63e8e33bc47105a2/gdal-3.13.patch";
> +        hash = "sha256-tW8XbeD98jPzfWG8QVFO3gNJKYfFDcfNtjOtql2fQzw=";
> +      })

It may make sense to shoot them an email about anubis blocking nixpkgs user agent. In the meantime, vendoring the patch is probably fine. I'd always prefer an upstream patch over some arch patch, also because upstream patch will certainly fail to apply once we update, and some random downstream patch may not (though here it would)
