From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: prefer `makeSearchPathOutput` over `symlinkJoin` for `separateDebugInfo`
Date: Wed, 27 Aug 2025 18:19:58 +0000
Message-ID: <437596.rc2304955277@nixpkgs.nixlore.dev>
In-Reply-To: <437596.rc2304867571@nixpkgs.nixlore.dev>
References: <437596@nixpkgs.nixlore.dev> <437596.rc2304867571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437596#discussion_r2304955277
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1017,47 +1017,41 @@ If set to `true`, the standard environment will enable debug information in C/C+
>  To make GDB find debug information for the `socat` package and its dependencies, you can use the following `shell.nix`:
> 
>  ```nix
> -let
> -  pkgs = import ./. {
> +{
> +  pkgs ? import <nixpkgs> {

I figured it'd be more in line with other examples, including https://github.com/nixos/nixpkgs/blob/35ef24094a313a4f4e6ae80c749c0e2108d6e10d/doc/stdenv/stdenv.chapter.md?plain=1#L300-L304 in the same file.
I can only find 3 references to importing `./.` in the nixpkgs manual vs 82 imports of `<nixpkgs>`.
