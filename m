From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ycmd: unstable-2023-11-06 -> unstable-2025-06-16
Date: Mon, 11 Aug 2025 13:08:39 +0000
Message-ID: <430772.rc2266710995@nixpkgs.nixlore.dev>
In-Reply-To: <430772.rc2266016816@nixpkgs.nixlore.dev>
References: <430772@nixpkgs.nixlore.dev> <430772.rc2266016816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430772#discussion_r2266710995
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yc/ycmd/package.nix b/pkgs/by-name/yc/ycmd/package.nix
> @@ -84,6 +84,16 @@ stdenv.mkDerivation {
>      mkdir -p $out/bin
>      ln -s $out/lib/ycmd/ycmd/__main__.py $out/bin/ycmd
>  
> +    ## Work-around CMake/Nix naming of `.so` output
> +    ln -s $out/lib/ycmd/ycm_core.cpython-[[:digit:]-][^[:space:]]*-gnu.so $out/lib/ycmd/ycm_core.so

instead of `so` extension ofc, if that wasn't clear
