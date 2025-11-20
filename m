From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] uclibc-ng: improve detection of FPU, endianess and ABI
Date: Thu, 20 Nov 2025 15:33:07 +0000
Message-ID: <458935.rc2546551665@nixpkgs.nixlore.dev>
In-Reply-To: <458935.patch.e8b384078f32@nixpkgs.nixlore.dev>
References: <458935@nixpkgs.nixlore.dev> <458935.patch.e8b384078f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458935#discussion_r2546551665
X-GitHub-Login: alyssais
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
>      CONFIG_ARM_EABI y
> +  ''
> +  + lib.optionalString (stdenv.hostPlatform.isAarch32) ''

Removing isCross seems unrelated to the purpose of this commit as described in its commit message.
