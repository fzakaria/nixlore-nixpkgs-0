From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: restrict darwin int ptr workaround to affected GHCs
Date: Mon, 22 Sep 2025 07:13:14 +0000
Message-ID: <444983.rc2366935739@nixpkgs.nixlore.dev>
In-Reply-To: <444983.patch.9a1da95d15e1@nixpkgs.nixlore.dev>
References: <444983@nixpkgs.nixlore.dev> <444983.patch.9a1da95d15e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444983#discussion_r2366935739
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -549,12 +549,19 @@ let
> [...]
> -      "-Wno-error=int-conversion"
> -      + lib.optionalString (env ? NIX_CFLAGS_COMPILE) (" " + env.NIX_CFLAGS_COMPILE);
> -  };
> +  # Works around https://gitlab.haskell.org/ghc/ghc/-/issues/23456. krank:ignore-line
> +  //
> +    optionalAttrs
> +      (
> +        (lib.versionOlder ghc.version "9.6.5" || lib.versionOlder ghc.version "9.8.2")

I'm confused by this conditional. This there something missing? Did you intend to say "GHC 9.8.1 has the same problem"? If that's the case there would need to be a check for "at least 9.8" for that part of the conditional as well.

Since we don't have any 9.8 minor below 9.8.4 in the tree, we don't need that part, so:

```suggestion
        lib.versionOlder ghc.version "9.6.5"
```
