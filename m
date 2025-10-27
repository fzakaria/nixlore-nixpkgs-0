From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c0: fix compilation on Linux
Date: Mon, 27 Oct 2025 10:29:10 +0000
Message-ID: <456140.rc2465153518@nixpkgs.nixlore.dev>
In-Reply-To: <456140.patch.b7efebba7100@nixpkgs.nixlore.dev>
References: <456140@nixpkgs.nixlore.dev> <456140.patch.b7efebba7100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456140#discussion_r2465153518
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c0/default.nix b/pkgs/development/compilers/c0/default.nix
> @@ -36,6 +36,10 @@ stdenv.mkDerivation rec {
>        --replace '`../get_version.sh`' '${version}' \
>        --replace '`date`' '1970-01-01T00:00:00Z' \
>        --replace '`hostname`' 'nixpkgs'
> +    patchShebangs cc0/compiler/bin/coin-mlton
> +    patchShebangs cc0/compiler/bin/cc0-mlton-with-o0-support
> +    patchShebangs cc0/compiler/bin/coin-mlton-with-o0-support
> +    patchShebangs cc0/compiler/bin/cpfiles

`patchShebangs` can take a single directory as well, so this all can be shortened to
```suggestion
    patchShebangs cc0/compiler/bin
```
or a glob of specific files, if you don't wanna patch them all

but you must also specify --host or --build flag for `patchShebangs`, depending if these scripts are executed at build time or at run time
