From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asm-lsp: fix build with sys lib
Date: Mon, 09 Nov 2026 07:05:42 +0000
Message-ID: <585280.rc4510187101@nixpkgs.nixlore.dev>
In-Reply-To: <585280.rc4510010307@nixpkgs.nixlore.dev>
References: <585280@nixpkgs.nixlore.dev> <585280.rc4510010307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585280#discussion_r4510187101
X-GitHub-Login: eihqnh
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

thanks!
```nix
buildInputs = [ zstd ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ openssl ];
```
Is this what you meant? i have no darwin not really sure
