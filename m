From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmidump: init at 0-unstable-2026-03-13
Date: Fri, 25 Jul 2025 15:16:53 +0000
Message-ID: <427818.rc2231395919@nixpkgs.nixlore.dev>
In-Reply-To: <427818.rc2226442410@nixpkgs.nixlore.dev>
References: <427818@nixpkgs.nixlore.dev> <427818.rc2226442410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427818#discussion_r2231395919
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wm/wmidump/0001-fix-cross-compilation.patch b/pkgs/by-name/wm/wmidump/0001-fix-cross-compilation.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 462d1c4..f78adf0 100644
> +--- a/Makefile
> ++++ b/Makefile
> +@@ -1,6 +1,6 @@
> + NAME	= wmidump
> + 
> +-CC	= gcc
> ++CC	?= gcc

> maybe adding `makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];` would help

Oh, that's nice! I actually tried using `makeFlags`, but did it with `"CC=$(CC)"` which gave me a `Recursive variable 'CC' references itself` error. Your solution is much more elegant!

The more you use nixpkgs, the more you understand how powerful its `lib`, `stdenv` and `mkDerivation` really are.
