From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Sat, 13 Sep 2025 15:30:42 +0000
Message-ID: <441204.rc2346794402@nixpkgs.nixlore.dev>
In-Reply-To: <441204.rc2345624022@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev> <441204.rc2345624022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#discussion_r2346794402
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

We could try, but I'd imagine that this only shifts the problem. There could be other cases where it's not the benchmark, but some of the tests. When we explicitly disable these relevant parts in Nixpkgs, then we don't need their dependencies either.

Doing it this way means we'd be in some kind of a deadlock situation:
- The script would remove the dependency because it's broken and outdated.
- The script would then remove the package itself.
- We try to add the package back and the only way to do it might be to do `dontCheck`.
- The script can't tell and would remove the package the next time it's run.

So I really think we should not change the package expressions at all and instead pass `throw`'s or `null`'s - and improve on that in the future.

I mean... we could theoretically just take this little piece of the alias PR already and use that independently of `config.allowAliases`:

https://github.com/NixOS/nixpkgs/pull/442066/files#diff-bfe3742899d9abd995e3b03ca21225dfc95b9d94d49898c45f2dfc435428c140R231-R234

Aka, we'd create a tiny fake "derivation" (so much fake that it doesn't even have `type = derivation`). Thus would just prevent the Eval errors in CI, because it's essentially an attrset without `recurseForDerivations`. But when this is used as a dependency for any hackage package, it will trigger the error.
