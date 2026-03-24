From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell.compiler:_prevent_hadrian_from_setting_?= =?utf-8?q?libffi/gmp_flags_in_st=E2=80=A6?=
Date: Tue, 24 Mar 2026 10:51:24 +0000
Message-ID: <501983.rc2980671809@nixpkgs.nixlore.dev>
In-Reply-To: <501983.rc2977891674@nixpkgs.nixlore.dev>
References: <501983@nixpkgs.nixlore.dev> <501983.rc2977891674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501983#discussion_r2980671809
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -325,6 +325,10 @@
>          ./ghc-9.6-or-later-docs-sphinx-9.patch
>        ]
>  
> +      ++ lib.optionals (stdenv.hostPlatform != stdenv.targetPlatform || stdenv.buildPlatform != stdenv.hostPlatform) [

I'm going to remove that conditional anyways, but I don't think it is necessary in usual cases. Nixpkgs only constructs two of the values initially (form local and crossSystem) which are threaded through so pointer equality does work fine in general.
