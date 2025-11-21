From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] uclibc-ng: improve detection of FPU, endianess and ABI
Date: Fri, 21 Nov 2025 08:36:17 +0000
Message-ID: <458935.rc2548953178@nixpkgs.nixlore.dev>
In-Reply-To: <458935.rc2546551793@nixpkgs.nixlore.dev>
References: <458935@nixpkgs.nixlore.dev> <458935.rc2546551793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458935#discussion_r2548953178
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
> @@ -51,8 +51,10 @@ let
>    + lib.optionalString (stdenv.hostPlatform.gcc.float or "" == "soft") ''
>      UCLIBC_HAS_FPU n
>    ''
> -  + lib.optionalString (stdenv.hostPlatform.isAarch32 && isCross) ''
> +  + lib.optionalString (lib.hasInfix "uclibceabi" stdenv.hostPlatform.config) ''

> Will it never be set to e.g. "uclibcgnueabi"?

I'll give it a shot. I'm open to add support for additional configurations, but only if I manage to build a working toolchain for such configurations.

> It might be better to introduce an isEabi predicate in lib.systems if we don't already have one?

ACK, will take a look.
