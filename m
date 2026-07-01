From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.ipython: disable timing sensitive tests
Date: Wed, 01 Jul 2026 22:01:04 +0000
Message-ID: <536908.rc3509276367@nixpkgs.nixlore.dev>
In-Reply-To: <536908.patch.d0a2b56b4fd0@nixpkgs.nixlore.dev>
References: <536908@nixpkgs.nixlore.dev> <536908.patch.d0a2b56b4fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536908#discussion_r3509276367
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipython/default.nix b/pkgs/development/python-modules/ipython/default.nix
> @@ -85,7 +85,12 @@ buildPythonPackage (finalAttrs: {
> [...]
>  
> -  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin) [
> +  disabledTests = [
> +    # timing sensitive
> +    "test_debug_magic_passes_through_generators"
> +    "test_nest_embed"
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [

```suggestion
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
```
nit
