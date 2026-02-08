From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: revise line in Fixed-point arguments of `mkDerivation`
Date: Sun, 08 Feb 2026 13:49:46 +0000
Message-ID: <488263.rc2779292801@nixpkgs.nixlore.dev>
In-Reply-To: <488263.patch.34513330fcc1@nixpkgs.nixlore.dev>
References: <488263@nixpkgs.nixlore.dev> <488263.patch.34513330fcc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488263#discussion_r2779292801
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -513,7 +513,7 @@ Unless set to `false`, some build systems with good support for parallel buildin
>  
>  ### Fixed-point arguments of `mkDerivation` {#mkderivation-recursive-attributes}
>  
> -If you pass a function to `mkDerivation`, it will receive as its argument the final arguments, including the overrides when reinvoked via `overrideAttrs`. For example:
> +If you pass a function to `mkDerivation`, it will call the function with said functions body (the attribute set) as the argument, including the overrides when reinvoked via `overrideAttrs`. For example:

A less terse version might flow a bit better, stopping at the intent and continuing from there. Something like this?

```suggestion
If you pass a function to `mkDerivation`, it will call the function with an argument that represents the final state of the package: the return value of the function itself, with any overrides applied, as the function is reinvoked by any `overrideAttrs` calls. For example:
```

I've left out your suggestion to perhaps use "package attrset" because I think that term is better to apply to the package *returned* by `mkDerivation`, which is again a slightly different thing.

I think we'll want to thoroughly solve these confusingly similar attrsets by replacing `mkDerivation` eventually, but until then, adjustments like this PR are extremely valuable despite such problems in the design affecting the docs.
