From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-sitter: 0.26.11 -> 0.27.1
Date: Sun, 11 Oct 2026 19:08:25 +0000
Message-ID: <572638.rc4242827250@nixpkgs.nixlore.dev>
In-Reply-To: <572638.patch.f806f7b71fbf@nixpkgs.nixlore.dev>
References: <572638@nixpkgs.nixlore.dev> <572638.patch.f806f7b71fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572638#discussion_r4242827250
X-GitHub-Login: nekowinston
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

should we introduce this into the top-level `all-packages.nix as` `tree-sitter-with-wasm` or similar, to not use overrides?
