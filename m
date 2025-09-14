From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Sun, 14 Sep 2025 16:17:35 +0000
Message-ID: <441204.rc2347418125@nixpkgs.nixlore.dev>
In-Reply-To: <441204.rc2345624022@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev> <441204.rc2345624022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#discussion_r2347418125
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/initial-packages.nix b/pkgs/development/haskell-modules/initial-packages.nix
> @@ -3,4 +3,12 @@ args@{
>    lib,
>    callPackage,
>  }:
> -self: (import ./hackage-packages.nix args self)
> +self:
> +(import ./hackage-packages.nix args self)
> +// lib.genAttrs (lib.importJSON ./configuration-hackage2nix/excluded.json).excluded-packages (

> (Not directly related: consider `let foo = builtins.fromJSON (builtins.readFile …).foo; in …` _outside_ of any lambda, which will benefit from the import cache.)

Done.

> Aka, we'd create a tiny fake "derivation" (so much fake that it doesn't even have `type = derivation`). Thus would just prevent the Eval errors in CI, because it's essentially an attrset without `recurseForDerivations`. But when this is used as a dependency for any hackage package, it will trigger the error.

Did that. This will throw the same error with and without `allowAliases`, but still pass CI.
