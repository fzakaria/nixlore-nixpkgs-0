From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc15: 15.2.0 -> 15.3.0
Date: Wed, 17 Jun 2026 05:22:38 +0000
Message-ID: <532074.rc3425747702@nixpkgs.nixlore.dev>
In-Reply-To: <532074.rc3425678724@nixpkgs.nixlore.dev>
References: <532074@nixpkgs.nixlore.dev> <532074.rc3425678724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532074#discussion_r3425747702
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -216,11 +216,14 @@ pipe
> [...]
> +        urls =
>            if isSnapshot then
> -            "mirror://gcc/snapshots/${majorVersion}-${snapDate}/gcc-${majorVersion}-${snapDate}.tar.xz"
> +            [ "mirror://gcc/snapshots/${majorVersion}-${snapDate}/gcc-${majorVersion}-${snapDate}.tar.xz" ]
>            else
> -            "mirror://gcc/releases/gcc-${version}/gcc-${version}.tar.xz";
> +            [
> +              "https://ftp.gnu.org/gnu/gcc/gcc-${version}/gcc-${version}.tar.xz"

`gcc` is a bootstrap package. It means that it's earlier versions have to use bootstrap versions of `fetchurl`. Bootstrap version of `fetchurl` has quite a few limitations. I think one of them is inability to use more than one URI behind the `mirror://` (https://github.com/NixOS/nixpkgs/blob/0c505d8bfaa1c33a627d8db7ee0f7f8b894c71c5/pkgs/build-support/fetchurl/boot.nix#L50).

It means that if the first URI does not contain `gcc` copy (and frequently it does not as it takes time to propagate the release) you just get the error back after the first fetch failure attempt.

I suggest prepending a new `gcc` path to `pkgs/build-support/fetchurl/mirrors.nix` instead.
