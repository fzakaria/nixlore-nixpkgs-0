From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: fix build with modern compilers
Date: Sat, 10 Jan 2026 11:41:59 +0000
Message-ID: <478703.rc2678587633@nixpkgs.nixlore.dev>
In-Reply-To: <478703.patch.13e3a337def6@nixpkgs.nixlore.dev>
References: <478703@nixpkgs.nixlore.dev> <478703.patch.13e3a337def6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478703#discussion_r2678587633
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
> @@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
>      install_name_tool -add_rpath ${mesa_glu.out}/lib $out/lib/magic/tcl/magicexec
>    '';
>  
> -  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
> +  env.NIX_CFLAGS_COMPILE = "-std=gnu89 -Wno-implicit-function-declaration";

What was the error you got?
Maybe it's worth to add a comment.
