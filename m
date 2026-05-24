From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] efitools: Fix cross-compile
Date: Sun, 24 May 2026 21:18:59 +0000
Message-ID: <486185.rc3295318091@nixpkgs.nixlore.dev>
In-Reply-To: <486185.patch.abfe15ab4e7c@nixpkgs.nixlore.dev>
References: <486185@nixpkgs.nixlore.dev> <486185.patch.abfe15ab4e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486185#discussion_r3295318091
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbsigntool/package.nix b/pkgs/by-name/sb/sbsigntool/package.nix
> @@ -44,6 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      substituteInPlace configure.ac --replace "@@NIX_GNUEFI@@" "${gnu-efi}"
>  
> +    # Fix EFI_ARCH to use target architecture instead of build machine's uname -m
> +    substituteInPlace configure.ac \
> +      --replace-warn 'EFI_ARCH=$(uname -m | sed' 'EFI_ARCH=$(echo ${stdenv.hostPlatform.parsed.cpu.name} | sed'

```suggestion
      --replace-fail 'EFI_ARCH=$(uname -m | sed' 'EFI_ARCH=$(echo ${stdenv.hostPlatform.parsed.cpu.name} | sed'
```
