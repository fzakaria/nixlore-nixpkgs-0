From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Wed, 29 Apr 2026 13:09:42 +0000
Message-ID: <513858.rc3161216114@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3160168443@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3160168443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3161216114
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -427,17 +429,24 @@ let
> [...]
> -          else if isList dep then
> -            checkDependencyList' ([ index ] ++ positions) name dep
> -          else
> -            throw "Dependency is not of a valid type: ${
> -              concatMapStrings (ix: "element ${toString ix} of ") ([ index ] ++ positions)
> -            }${name} for ${attrs.name or attrs.pname}"
> -        ) deps;
> +        if all (dep: dep == null || isDerivation dep || isString dep || isPath dep) deps then

I'm OK with having a call to `all` if it makes a difference.
I'd at least want to bind the predicate:
```nix
dep: dep == null || isDerivation dep || isString dep || isPath dep
```
to a variable so we don't have the exact same code snippet twice.
