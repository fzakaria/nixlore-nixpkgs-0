From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: fix firecracker static build.
Date: Wed, 12 Nov 2025 17:00:07 +0000
Message-ID: <460374.rc2519104352@nixpkgs.nixlore.dev>
In-Reply-To: <460374.rc2518806443@nixpkgs.nixlore.dev>
References: <460374@nixpkgs.nixlore.dev> <460374.rc2518806443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460374#discussion_r2519104352
X-GitHub-Login: usertam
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

I see, it makes sense. I like the new comments reflecting that.
