From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use generic builder for toolchain
Date: Sun, 15 Nov 2026 00:36:15 +0000
Message-ID: <588386.rc4576411606@nixpkgs.nixlore.dev>
In-Reply-To: <588386.patch.09ad708dd31d@nixpkgs.nixlore.dev>
References: <588386@nixpkgs.nixlore.dev> <588386.patch.09ad708dd31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588386#discussion_r4576411606
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
> @@ -1,199 +1,22 @@
> [...]
> -in
> -stdenv.mkDerivation (finalAttrs: {
> -  pname = "go";
>    version = "1.27.3";
> -
> +in
> +callPackage ./generic.nix {
> +  inherit version;

nit: this could just be inlined with a `rec` set for reusing it in `url`, no need for a full `let`-`in`
