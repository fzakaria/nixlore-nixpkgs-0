From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applgrid: fix build on darwin
Date: Sat, 15 Nov 2025 01:26:47 +0000
Message-ID: <460224.rc2529368375@nixpkgs.nixlore.dev>
In-Reply-To: <460224.patch.e098913f490c@nixpkgs.nixlore.dev>
References: <460224@nixpkgs.nixlore.dev> <460224.patch.e098913f490c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460224#discussion_r2529368375
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/applgrid/package.nix b/pkgs/by-name/ap/applgrid/package.nix
> @@ -38,7 +38,10 @@ stdenv.mkDerivation rec {
>    ''
>    + (lib.optionalString stdenv.hostPlatform.isDarwin ''
>      substituteInPlace src/Makefile.in \
> -      --replace-fail "gfortran -print-file-name=libgfortran.a" "gfortran -print-file-name=libgfortran.dylib"
> +      --replace-fail "gfortran -print-file-name=libgfortran.a" "gfortran -print-file-name=libgfortran.dylib" \

This is also under the assumption of `!stdenv.hostPlatform.isStatic`?
