From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angie: skip nginx cross-compilation patches
Date: Mon, 07 Sep 2026 22:52:19 +0000
Message-ID: <558139.rc3952986122@nixpkgs.nixlore.dev>
In-Reply-To: <558139.patch.764a70f8bbf3@nixpkgs.nixlore.dev>
References: <558139@nixpkgs.nixlore.dev> <558139.patch.764a70f8bbf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558139#discussion_r3952986122
X-GitHub-Login: Ma27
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

This seems like a weird interface to me since you can now have `applyCrossPatches = true;` and yet the patches aren't being applied.
Any reason against doing `applyCrossPatches ? stdenv.hostPlatform.canExecute stdenv.buildPlatform` and then only `optionals applyCrossPatches` here?

@leona-ya what's your take on this?
I'm not very happy about the nginx builder having to support random forks of that codebase with different levels of divergence. I guess the least we should to is prohibit new packages from using this API.
