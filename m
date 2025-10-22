From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: add fix-point argument support
Date: Wed, 22 Oct 2025 13:06:34 +0000
Message-ID: <454428.rc2452035364@nixpkgs.nixlore.dev>
In-Reply-To: <454428.rc2451363682@nixpkgs.nixlore.dev>
References: <454428@nixpkgs.nixlore.dev> <454428.rc2451363682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454428#discussion_r2452035364
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -97,7 +97,11 @@ let
>      "wheel"
>    ];
>  
> -  cleanAttrs = flip removeAttrs [
> +in
> +lib.extendMkDerivation {
> +  constructDrv = python.stdenv.mkDerivation;

Thanks for linking those. This is clearly a duplicate of https://github.com/NixOS/nixpkgs/pull/271387, I'm not sure why I didn't find it (I _did_ look)!

Yes, we do need to deal with how `stdenv` is overridden, (that's one of the main reasons this is a draft, see the TODO above). I was imagining that we throw when `attrs ? stdenv` and instead override the builder; looking at https://github.com/NixOS/nixpkgs/pull/271762 it seems you had the same idea.

It's sad to see https://github.com/NixOS/nixpkgs/pull/271762 and https://github.com/NixOS/nixpkgs/pull/366593 stalled without much feedback. Let's try and push to get those merged.
