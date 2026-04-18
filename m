From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Sat, 18 Apr 2026 00:59:09 +0000
Message-ID: <504293.rc3104158386@nixpkgs.nixlore.dev>
In-Reply-To: <504293.rc3040853517@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev> <504293.rc3040853517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#discussion_r3104158386
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
> @@ -166,13 +176,41 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional withLua allBeamDeps.luerl
>    ++ lib.optional withRedis allBeamDeps.eredis;
>  
> +  npmDeps =
> +    if npmToolingUsed then

Just use `withBootstrap` instead of `npmToolingUsed`. Also, maybe use `lib.optionalDrvAttr` to make the code cleaner
