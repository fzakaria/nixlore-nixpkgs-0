From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] uclibc-ng: improve detection of FPU, endianess and ABI
Date: Fri, 21 Nov 2025 08:36:14 +0000
Message-ID: <458935.rc2548953072@nixpkgs.nixlore.dev>
In-Reply-To: <458935.rc2546551665@nixpkgs.nixlore.dev>
References: <458935@nixpkgs.nixlore.dev> <458935.rc2546551665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458935#discussion_r2548953072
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
>      CONFIG_ARM_EABI y
> +  ''
> +  + lib.optionalString (stdenv.hostPlatform.isAarch32) ''

To be honest I have no idea why `isCross` was there. The oldest reference to check if we're cross compiling dates back to d65fe65616f28b60102fd9d05e593676e5a75555.

The whole handling of `uclibc` for ARM seemed to be targeting a very specific device the original developer had in mind.

Shall I add a comment on the commit message on the line "This commit also removes isCross which was there for unclear reasons."?
