From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib, mkDerivation: Document overriding functions
Date: Wed, 27 Aug 2025 10:57:57 +0000
Message-ID: <428563.rc2303587777@nixpkgs.nixlore.dev>
In-Reply-To: <428563.rc2294807551@nixpkgs.nixlore.dev>
References: <428563@nixpkgs.nixlore.dev> <428563.rc2294807551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428563#discussion_r2303587777
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -84,6 +84,10 @@ let
>        args = rattrs (args // { inherit finalPackage overrideAttrs; });
>        #              ^^^^
>  
> +      /**
> +        Override the attributes that were passed to `mkDerivation` in order to generate this derivation.
> +      */
> +      # NOTE: the above documentation had to be duplicated in `lib/customisation.nix`: `makeOverridable`.

It's for derivations that didn't go through `callPackage`:

```
nix-repl> :doc (stdenv.mkDerivation { }).overrideAttrs
Function overrideAttrs
… defined at
/home/user/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:92:9

Override the attributes that were passed to mkDerivation in order to generate
this derivation.
```
