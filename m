From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypytools: fix build with python 3.14
Date: Thu, 01 Jan 2026 03:36:28 +0000
Message-ID: <475770.rc2656065822@nixpkgs.nixlore.dev>
In-Reply-To: <475770.patch.ffc970376d3f@nixpkgs.nixlore.dev>
References: <475770@nixpkgs.nixlore.dev> <475770.patch.ffc970376d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475770#discussion_r2656065822
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypytools/default.nix b/pkgs/development/python-modules/pypytools/default.nix
> @@ -47,6 +47,12 @@ buildPythonPackage rec {
>        url = "https://github.com/antocuni/pypytools/commit/c6aed496ec35a6ef7ce9e95084849eebc16bafef.patch";
>        hash = "sha256-YoYRZmgueQmxRtGaeP4zEVxuA0U7TB0PmoYHHVI7ICQ=";
>      })
> +    # Fix ast.Num/ast.Index removal in Python 3.14, https://github.com/antocuni/pypytools/pull/5
> +    (fetchpatch {
> +      name = "fix-ast-314.patch";
> +      url = "https://github.com/antocuni/pypytools/commit/bce660de0316a3b757d0274d1871eb8d1a1a51f4.patch";

Please vendor this patch

https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches
