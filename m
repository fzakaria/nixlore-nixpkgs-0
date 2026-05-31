From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] warzone2100: add Darwin app bundle support
Date: Sun, 31 May 2026 15:04:58 +0000
Message-ID: <523847.rc3330413901@nixpkgs.nixlore.dev>
In-Reply-To: <523847.patch.7fd344e38b1d@nixpkgs.nixlore.dev>
References: <523847@nixpkgs.nixlore.dev> <523847.patch.7fd344e38b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523847#discussion_r3330413901
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
> @@ -121,16 +121,16 @@ stdenv.mkDerivation (finalAttrs: {
>      ''
>        printf '%s' '${cacheContent}' > build_tools/autorevision.cache
>  
> -      substituteInPlace lib/exceptionhandler/dumpinfo.cpp \
> -        --replace '"which "' '"${which}/bin/which "'
> -      substituteInPlace lib/exceptionhandler/exceptionhandler.cpp \
> -        --replace "which %s" "${which}/bin/which %s"

ah, I see why you wrapped the executable in the other commit. Then this change should be moved to the same commit.

Why did you change this to a wrapper though?
