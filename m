From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] efitools: Fix cross-compile
Date: Sun, 24 May 2026 21:17:59 +0000
Message-ID: <486185.rc3295317018@nixpkgs.nixlore.dev>
In-Reply-To: <486185.patch.c7d0f5d1100c@nixpkgs.nixlore.dev>
References: <486185@nixpkgs.nixlore.dev> <486185.patch.c7d0f5d1100c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486185#discussion_r3295317018
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ef/efitools/package.nix b/pkgs/by-name/ef/efitools/package.nix
> @@ -44,9 +47,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      sed -i '$asign-efi-sig-list.o flash-var.o: CFLAGS += -D_GNU_SOURCE' Makefile
>      substituteInPlace lib/console.c --replace "EFI_WARN_UNKOWN_GLYPH" "EFI_WARN_UNKNOWN_GLYPH"
> +    # Fix cross-compilation: use $(AR) and $(NM) variables instead of hardcoded commands
> +    substituteInPlace Make.rules --replace-warn 'ar rcv' '$(AR) rcv'
> +    substituteInPlace Make.rules --replace-warn 'nm -D' '$(NM) -D'
> +    # Fix cross-compilation: use cross-toolchain objcopy
> +    substituteInPlace Make.rules --replace-warn 'OBJCOPY		= objcopy' 'OBJCOPY		= ${stdenv.cc.targetPrefix}objcopy'
>      patchShebangs .

```suggestion
    substituteInPlace Make.rules --replace-fail 'ar rcv' '$(AR) rcv'
    substituteInPlace Make.rules --replace-fail 'nm -D' '$(NM) -D'
    # Fix cross-compilation: use cross-toolchain objcopy
    substituteInPlace Make.rules --replace-fail 'OBJCOPY		= objcopy' 'OBJCOPY		= ${stdenv.cc.targetPrefix}objcopy'
   patchShebangs .
```

Let's be strict here; I'd rather catch regressions early, and it should be pretty easy to fix the replacements if these break in the future
