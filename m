From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angie: skip nginx cross-compilation patches
Date: Fri, 18 Sep 2026 21:51:06 +0000
Message-ID: <558139.rc4050962793@nixpkgs.nixlore.dev>
In-Reply-To: <558139.rc3952986122@nixpkgs.nixlore.dev>
References: <558139@nixpkgs.nixlore.dev> <558139.rc3952986122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558139#discussion_r4050962793
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -231,7 +232,7 @@ stdenv.mkDerivation {
>        # Upstream may be against cross-compilation patches.
>        # https://trac.nginx.org/nginx/ticket/2240 https://trac.nginx.org/nginx/ticket/1928#comment:6
>        # That dev quit the project in 2024 so the stance could be different now.
> -      ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> +      ++ lib.optionals (applyCrossPatches && stdenv.hostPlatform != stdenv.buildPlatform) [

@Ma27 no reason against it, so I made that change.

One detail: the default is `!stdenv.buildPlatform.canExecute stdenv.hostPlatform`,
not the operand order in your snippet, since as written it evaluates to `true` on
a native build and `false` for `pkgsCross.aarch64-multiplatform`.

Rebuilt `pkgsStatic.angie` and `pkgsStatic.nginx` on x86_64-linux.
