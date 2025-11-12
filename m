From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: fix firecracker static build.
Date: Wed, 12 Nov 2025 19:17:50 +0000
Message-ID: <460374.rc2519502661@nixpkgs.nixlore.dev>
In-Reply-To: <460374.patch.e589bb3c32b8@nixpkgs.nixlore.dev>
References: <460374@nixpkgs.nixlore.dev> <460374.patch.e589bb3c32b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460374#discussion_r2519502661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
> @@ -30,12 +30,20 @@ rustPlatform.buildRustPackage rec {
> [...]
>    # glibc/.../string_fortified.h: error: '__builtin_memcpy' specified bound exceeds maximum object size [-Werror=stringop-overflow=]
> +  #
> +  # For cpu-template-helper: patch build.rs to use stdenv's cc which ensures the correct compiler is used across all stdenv's.
> +  #
> +  # For seccompiler: fix hardcoded /usr/local/lib path to libseccomp.lib, this makes sure rustc can find seccomp across stdenv's(including pkgsStatic).
>    postPatch = ''
>      substituteInPlace $cargoDepsCopy/aws-lc-sys-*/aws-lc/crypto/asn1/a_bitstr.c \
>        --replace-warn '(len > INT_MAX - 1)' '(len < 0 || len > INT_MAX - 1)'

```suggestion
      --replace-fail '(len > INT_MAX - 1)' '(len < 0 || len > INT_MAX - 1)'
```
we don't want to silently ignore when this changes, right?
