From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: fix firecracker static build.
Date: Mon, 10 Nov 2025 16:03:59 +0000
Message-ID: <460374.rc2511138932@nixpkgs.nixlore.dev>
In-Reply-To: <460374.patch.e589bb3c32b8@nixpkgs.nixlore.dev>
References: <460374@nixpkgs.nixlore.dev> <460374.patch.e589bb3c32b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460374#discussion_r2511138932
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
> @@ -32,7 +32,12 @@ rustPlatform.buildRustPackage rec {
> [...]
>      substituteInPlace $cargoDepsCopy/aws-lc-sys-*/aws-lc/crypto/asn1/a_bitstr.c \
> -      --replace-warn '(len > INT_MAX - 1)' '(len < 0 || len > INT_MAX - 1)'
> +      --replace-warn '(len > INT_MAX - 1)' '(len < 0 || len > INT_MAX - 1)' \
> +
> +    # In pkgsStatic set, there is no "gcc" on PATH, instead it's called "<hostPlatform.rust.rustcTargetSpec>-gcc".
> +    # Patch build.rs to use that compiler when invoked via "gcc".
> +    substituteInPlace src/cpu-template-helper/build.rs \
> +      --replace-warn '"gcc"' '"'"$CC"'"'

```suggestion
      --replace-warn '"gcc"' "\"$CC\""
```
a bit more readable
