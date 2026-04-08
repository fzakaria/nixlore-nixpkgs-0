From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] casacpp, libsakura, python3Packages.{casaconfig,casatools,casatasks}: init; casacore: update build inputs
Date: Wed, 08 Apr 2026 02:43:21 +0000
Message-ID: <507670.rc3048910116@nixpkgs.nixlore.dev>
In-Reply-To: <507670.patch.fc8c57ea28ab@nixpkgs.nixlore.dev>
References: <507670@nixpkgs.nixlore.dev> <507670.patch.fc8c57ea28ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507670#discussion_r3048910116
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/casaconfig/default.nix b/pkgs/development/python-modules/casaconfig/default.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  setuptools,
> +  certifi,
> +}:
> +buildPythonPackage rec {

you did rec here and finalAttrs elsewhere.

Honestly, I am fine with either, and this is not a blocking comment by any means.

With finalAttrs you only have to update version in 1 place when overriding, but it still will fail and tell you to put a new hash, so it doesn't matter either way.

I usually do rec personally because of that, but I am not sure if there is an actual style guide out there saying which way is best to use.

I'm only commenting on it here because this one is different, and to engage in the usual review pedantry

It seems to build all of them fine on my machine and things don't seem to be throwing errors when I run them

Looks good to me!
