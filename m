From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Sat, 13 Sep 2025 10:37:55 +0000
Message-ID: <441204.rc2346347999@nixpkgs.nixlore.dev>
In-Reply-To: <441204.rc2345624022@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev> <441204.rc2345624022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#discussion_r2346347999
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

> Why not do a more extreme version of this
> 
> ```nix
> lib.optionalAttrs config.allowAliases (lib.genAttrs …)
> ```
> 
> CI would flag issues with this that would otherwise stay hidden and it should be a bit faster.

I assume you mean it literally like this, so not creating these attributes without aliases. That won't work, because...

> This also introduces the weird property that stuff will fail to evaluate with aliases, but not without them. I think it is usually not worth it to keep around package expressions for packages that are missing dependencies.

The problem is that some packages are missing these dependencies *but are still building fine*. They might miss these dependencies for the benchmark, which is not enabled by default. If we remove these packages, that will remove a ton of actually building packages - and I think some very central packages with a *lot* of reverse dependencies are that way.

The problem is that "missing argument" throws way too early. We really need something like #442066 to get both of:
- Not failing eval for the `haskellPacakges.` exposed attributes, because they are not evaluated.
- But failing eval when any of these dependencies are *used from other packages*.

Currently we *have* to go back to `null`, otherwise eval will just fail on hitting them in `haskellPackages.`.
