From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcraft: init at 0.14.0
Date: Mon, 26 Oct 2026 11:43:17 +0000
Message-ID: <571437.rc4376822863@nixpkgs.nixlore.dev>
In-Reply-To: <571437.patch.baac8935f222@nixpkgs.nixlore.dev>
References: <571437@nixpkgs.nixlore.dev> <571437.patch.baac8935f222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571437#discussion_r4376822863
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfcraft/package.nix b/pkgs/by-name/pd/pdfcraft/package.nix
> @@ -50,23 +50,28 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    cargoTestFlags = [
> -    "--package=lightcraft-cli"
> +    "--package=pdfcraft-cli"
>    ];
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isx86_64 ''
> +    i8dot=("$cargoDepsCopy"/source-registry-0/rten-gemm-*/src/i8dot.rs)
> +    sed -i '/Avx512VnniIsa::new()/,+2d' "$i8dot"

is it possible to use substituteInPlace --replace-fail instead so we will see when this patch fails in the future
