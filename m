From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] uclibc-ng: improve detection of FPU, endianess and ABI
Date: Thu, 20 Nov 2025 15:33:39 +0000
Message-ID: <458935.rc2546553571@nixpkgs.nixlore.dev>
In-Reply-To: <458935.patch.e8b384078f32@nixpkgs.nixlore.dev>
References: <458935@nixpkgs.nixlore.dev> <458935.patch.e8b384078f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458935#discussion_r2546553571
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
> @@ -54,11 +54,17 @@ let
> [...]
> -  + lib.optionalString (stdenv.hostPlatform.isAarch32) ''
> +  + lib.optionalString (stdenv.hostPlatform.isLittleEndian) ''
>      ARCH_WANTS_BIG_ENDIAN n
>      ARCH_BIG_ENDIAN n
>      ARCH_WANTS_LITTLE_ENDIAN y
>      ARCH_LITTLE_ENDIAN y
> +  ''
> +  + lib.optionalString (stdenv.hostPlatform.isBigEndian) ''

No need for parentheses here and above.
