From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmidump: init at 0-unstable-2026-03-13
Date: Fri, 25 Jul 2025 12:16:47 +0000
Message-ID: <427818.rc2230940118@nixpkgs.nixlore.dev>
In-Reply-To: <427818.rc2226442410@nixpkgs.nixlore.dev>
References: <427818@nixpkgs.nixlore.dev> <427818.rc2226442410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427818#discussion_r2230940118
X-GitHub-Login: Aleksanaa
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

It should be `CC=${stdenv.cc.targetPrefix}cc`, maybe adding `makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];` would help
