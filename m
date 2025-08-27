From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: prefer `makeSearchPathOutput` over `symlinkJoin` for `separateDebugInfo`
Date: Wed, 27 Aug 2025 17:48:37 +0000
Message-ID: <437596.rc2304867571@nixpkgs.nixlore.dev>
In-Reply-To: <437596.patch.434e28684c73@nixpkgs.nixlore.dev>
References: <437596@nixpkgs.nixlore.dev> <437596.patch.434e28684c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437596#discussion_r2304867571
X-GitHub-Login: alyssais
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

This change belongs in a separate commit, if we have it at all.
