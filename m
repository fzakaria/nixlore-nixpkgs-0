From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] uclibc-ng: improve detection of FPU, endianess and ABI
Date: Mon, 29 Dec 2025 21:54:54 +0000
Message-ID: <458935.rc2651837251@nixpkgs.nixlore.dev>
In-Reply-To: <458935.rc2649728426@nixpkgs.nixlore.dev>
References: <458935@nixpkgs.nixlore.dev> <458935.rc2649728426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458935#discussion_r2651837251
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
> @@ -51,8 +51,10 @@ let
>    + lib.optionalString (stdenv.hostPlatform.gcc.float or "" == "soft") ''
>      UCLIBC_HAS_FPU n
>    ''
> -  + lib.optionalString stdenv.hostPlatform.isAarch32 ''
> +  + lib.optionalString stdenv.hostPlatform.isEabi ''
>      CONFIG_ARM_EABI y
> +  ''
> +  + lib.optionalString (stdenv.hostPlatform.isAarch32) ''

Fixed.
