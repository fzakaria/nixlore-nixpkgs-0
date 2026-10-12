From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-sitter: 0.26.11 -> 0.27.1
Date: Mon, 12 Oct 2026 20:02:04 +0000
Message-ID: <572638.rc4251862927@nixpkgs.nixlore.dev>
In-Reply-To: <572638.rc4242827250@nixpkgs.nixlore.dev>
References: <572638@nixpkgs.nixlore.dev> <572638.rc4242827250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572638#discussion_r4251862927
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umple-lsp/package.nix b/pkgs/by-name/um/umple-lsp/package.nix
> @@ -46,14 +34,9 @@ buildNpmPackage (finalAttrs: {
>  
>    nativeBuildInputs = [
>      nodejs
> -    pkgsCross.wasi32.stdenv.cc.bintools
> -    tree-sitter
> -    wasm-ld
> +    (tree-sitter.override { wasmSupport = true; })

you can if you'd like, but `.override` is fine in nixpkgs. it's mostly `.overrideAttrs` that is discouraged in-tree, since it uses api surface that's not really intentionally exposed.
