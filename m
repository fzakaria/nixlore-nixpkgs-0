From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix build for blast on darwin
Date: Fri, 15 May 2026 14:08:54 +0000
Message-ID: <520365.rc3248735552@nixpkgs.nixlore.dev>
In-Reply-To: <520365.patch.a6fbaa1536b3@nixpkgs.nixlore.dev>
References: <520365@nixpkgs.nixlore.dev> <520365.patch.a6fbaa1536b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520365#discussion_r3248735552
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blast/package.nix b/pkgs/by-name/bl/blast/package.nix
> @@ -30,6 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
>      "--without-makefile-auto-update"
>      "--with-dll" # build dynamic libraries (static are default)
>      "--with-sqlite3=${sqlite.dev}"
> +  ]
> +  ++ lib.optionals stdenv.isDarwin [

you may use `pkgs.llvmPackages.openmp` for optional deps
