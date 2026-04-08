From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Wed, 08 Apr 2026 08:25:10 +0000
Message-ID: <504293.rc3050079778@nixpkgs.nixlore.dev>
In-Reply-To: <504293.rc3040853517@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev> <504293.rc3040853517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#discussion_r3050079778
X-GitHub-Login: toastal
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

This doesn’t work. The current setup allows Nixpkgs Ejabberd users to opt out (`override { withBootstrap = false; }`) of the npm toolchain if not using Bootstrap. This boolean gates pulling in such a large (but maintainable) toolchain.
