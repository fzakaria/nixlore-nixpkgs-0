From: "brandonchinn178" <brandonchinn178@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hooky: 1.0.7 -> 1.0.10
Date: Tue, 01 Dec 2026 18:11:55 +0000
Message-ID: <591097.rc4758727667@nixpkgs.nixlore.dev>
In-Reply-To: <591097.rc4755364640@nixpkgs.nixlore.dev>
References: <591097@nixpkgs.nixlore.dev> <591097.rc4755364640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591097#discussion_r4758727667
X-GitHub-Login: brandonchinn178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hooky/package.nix b/pkgs/by-name/ho/hooky/package.nix
> @@ -72,6 +75,26 @@ haskell.lib.compose.justStaticExecutables (
> [...]
>        license = lib.licenses.bsd3;
>        mainProgram = "hooky";
> +    };
> +
> +  haskellPackagesForHooky = haskellPackages.extend (
> +    final: prev: {
> +      hooky = final.callPackage hookyDrv { };
> +      concurrent-output =

It could be changed for `haskellPackages` in general, but what right do I have to declare my fork as the canonical version of `concurrent-output`? I'd think `haskellPackages.concurrent-output` should be the upstream Hackage version unless a patch is absolutely necessary for nixpkgs reasons.

This `concurrent-output` fork just fixes a bug with ANSI escape characters. It's not important enough to override the upstream maintainer's version of `concurrent-output` for the entire Haskell ecosystem.
