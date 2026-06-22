From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-unwrapped, tree-sitter: add optional wasmtime support
Date: Mon, 22 Jun 2026 07:15:19 +0000
Message-ID: <534075.rc3450395283@nixpkgs.nixlore.dev>
In-Reply-To: <534075.patch.905b7c688468@nixpkgs.nixlore.dev>
References: <534075@nixpkgs.nixlore.dev> <534075.patch.905b7c688468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534075#discussion_r3450395283
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
> @@ -10,23 +10,39 @@
> [...]
>    enableShared ? !stdenv.hostPlatform.isStatic,
>    enableStatic ? stdenv.hostPlatform.isStatic,
> +  majorVersion ? "45",
>  }:
> +let
> +  sources = {
> +    "36" = {
> +      version = "36.0.11";

Can you tell if this breaks nix-update? I am on my phone right now
