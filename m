From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: support for MIX_TARGET
Date: Wed, 27 Aug 2025 21:13:14 +0000
Message-ID: <437325.rc2305309891@nixpkgs.nixlore.dev>
In-Reply-To: <437325.rc2304926942@nixpkgs.nixlore.dev>
References: <437325@nixpkgs.nixlore.dev> <437325.rc2304926942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437325#discussion_r2305309891
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -51,6 +52,8 @@ let
>          inherit version src;
>  
>          MIX_ENV = mixEnv;
> +        MIX_TARGET = mixTarget;

No, none that I can think of.  MIX_TARGET is treated just like MIX_ENV as far as I can tell.  If MIX_TARGET is unset, then `Mix.target()` returns `:host`.  `MIX_TARGET=host mix compile` for example builds in the same directory as a bare `mix compile`.  Only non-default targets get prefixed, i.e. setting `MIX_TARGET=host` only uses `_build/prod` never `_build/host_prod` 

I think the "MIX_TARGET" and "host" naming from mix is maybe a little confusing here.  As I've learned it really doesn't have anything to do with cross compilation per-say, it's really just another config variable. "client" and "server" configs would map to MIX_TARGET's potentially for instance, even if both were x86-64.
