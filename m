From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules: remove usage of `with`
Date: Tue, 28 Jul 2026 20:57:46 +0000
Message-ID: <546793.rc3669135841@nixpkgs.nixlore.dev>
In-Reply-To: <546793.patch.9d52526d9760@nixpkgs.nixlore.dev>
References: <546793@nixpkgs.nixlore.dev> <546793.patch.9d52526d9760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546793#discussion_r3669135841
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -2,19 +2,20 @@
> [...]
>    inherit (pkgs) lib;
>  
> -  warnAfterVersion =
> -    ver: pkg:
> -    lib.warnIf (lib.versionOlder ver
> -      super.${pkg.pname}.version
> -    ) "override for haskell.packages.ghc910.${pkg.pname} may no longer be needed" pkg;
> -

There are unrelated removals in the same commit that removes `with`. These should *at least* be split up.

However for `warnAfterVersion` this should certainly *not* be removed, even if it's unused in some of these version specific files. We are adding and removing calls to it all the time, and we sure don't want to add the function again and again.
