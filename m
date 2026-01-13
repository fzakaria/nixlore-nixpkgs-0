From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix cygwin build
Date: Tue, 13 Jan 2026 17:33:13 +0000
Message-ID: <476299.rc2687411555@nixpkgs.nixlore.dev>
In-Reply-To: <476299.patch.cde2dbab8159@nixpkgs.nixlore.dev>
References: <476299@nixpkgs.nixlore.dev> <476299.patch.cde2dbab8159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476299#discussion_r2687411555
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/libgcc.nix b/pkgs/development/compilers/gcc/common/libgcc.nix
> @@ -53,10 +53,9 @@ lib.pipe drv
> [...]
>  
>          enableLibGccOutput =
> -          (
> -            !(stdenv.targetPlatform.isWindows || stdenv.targetPlatform.isCygwin)
> -            || (lib.systems.equals stdenv.targetPlatform stdenv.hostPlatform)
> -          )
> +          # $libgcc logic is currently hardcoded for .so
> +          !stdenv.hostPlatform.isPE

The idea here is that this is broken for two different reasons when host or target are windows/cygwin.
