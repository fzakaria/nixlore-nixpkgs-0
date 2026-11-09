From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asm-lsp: fix build with sys lib
Date: Mon, 09 Nov 2026 06:29:59 +0000
Message-ID: <585280.rc4510010307@nixpkgs.nixlore.dev>
In-Reply-To: <585280.patch.9c183abbbd34@nixpkgs.nixlore.dev>
References: <585280@nixpkgs.nixlore.dev> <585280.patch.9c183abbbd34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585280#discussion_r4510010307
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asm-lsp/package.nix b/pkgs/by-name/as/asm-lsp/package.nix
> @@ -21,7 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ openssl ];
> +  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
> +    openssl
> +    zstd

This needs to be unconditional
