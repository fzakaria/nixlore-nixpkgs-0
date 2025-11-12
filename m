From: "vkryachko" <vkryachko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: fix firecracker static build.
Date: Wed, 12 Nov 2025 16:05:01 +0000
Message-ID: <460374.rc2518908465@nixpkgs.nixlore.dev>
In-Reply-To: <460374.rc2518806443@nixpkgs.nixlore.dev>
References: <460374@nixpkgs.nixlore.dev> <460374.rc2518806443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460374#discussion_r2518908465
X-GitHub-Login: vkryachko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
> @@ -33,9 +33,18 @@ rustPlatform.buildRustPackage rec {
>    postPatch = ''
>      substituteInPlace $cargoDepsCopy/aws-lc-sys-*/aws-lc/crypto/asn1/a_bitstr.c \
>        --replace-warn '(len > INT_MAX - 1)' '(len < 0 || len > INT_MAX - 1)'
> -  '';
> 
> -  buildInputs = [ libseccomp ];
> +    # In pkgsStatic set, there is no "gcc" on PATH, instead it's called "<hostPlatform.rust.rustcTargetSpec>-gcc".

I actually think these changes are useful for both dynamic and static
1. $CC: imo it's more technically correct to use $CC instead of gcc in build.rs, as this would also work in `clangStdenv` etc.
2. seccomp search path: Removing hardcoded /usr/local/lib is more explicit and also allows us to remove libseccomp from buildInputs, which iiuc only works accidentally for dynamic linking.

happy to be convinced otherwise, wdyt?
