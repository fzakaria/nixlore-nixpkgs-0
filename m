From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-unwrapped, tree-sitter: add optional wasmtime support
Date: Mon, 22 Jun 2026 13:14:07 +0000
Message-ID: <534075.rc3452470425@nixpkgs.nixlore.dev>
In-Reply-To: <534075.patch.aade615d9246@nixpkgs.nixlore.dev>
References: <534075@nixpkgs.nixlore.dev> <534075.patch.aade615d9246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534075#discussion_r3452470425
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
> @@ -30,6 +32,13 @@
>  
>  let
>    lua = if lib.meta.availableOn stdenv.hostPlatform luajit then luajit else lua5_1;
> +  treeSitterForNeovim =
> +    if wasmSupport then
> +      tree-sitter.override {
> +        wasmSupport = true;

we can just put `tree-sitter.override { inherit wasmSupport; }` in buildInputs
