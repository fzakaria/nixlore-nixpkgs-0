From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termcap: fix build
Date: Mon, 12 Jan 2026 07:40:35 +0000
Message-ID: <479265.rc2681152924@nixpkgs.nixlore.dev>
In-Reply-To: <479265.rc2681139105@nixpkgs.nixlore.dev>
References: <479265@nixpkgs.nixlore.dev> <479265.rc2681139105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479265#discussion_r2681152924
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termcap/package.nix b/pkgs/by-name/te/termcap/package.nix
> @@ -40,7 +42,7 @@ stdenv.mkDerivation rec {
>      "AR=${stdenv.cc.targetPrefix}ar"
>    ];
>  
> -  env.NIX_CFLAGS_COMPILE = toString (
> +  env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (

Kindly refer to previous discussion at https://github.com/NixOS/nixpkgs/pull/404723#discussion_r2443416212.

On the other hand this can also count as unnecessary changes so it could be reverted if wanted.
