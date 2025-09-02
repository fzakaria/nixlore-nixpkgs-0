From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: set meta.pkgConfigModules
Date: Tue, 02 Sep 2025 17:10:11 +0000
Message-ID: <436468.rc2316693693@nixpkgs.nixlore.dev>
In-Reply-To: <436468.rc2296679493@nixpkgs.nixlore.dev>
References: <436468@nixpkgs.nixlore.dev> <436468.rc2296679493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436468#discussion_r2316693693
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libwebp/package.nix b/pkgs/by-name/li/libwebp/package.nix
> @@ -79,6 +81,7 @@ stdenv.mkDerivation rec {
>        ;
>      inherit (python3.pkgs) pillow imread;
>      haskell-webp = haskellPackages.webp;
> +    pkg-config = testers.hasPkgConfigModules { package = libwebp; };

@roberth This was my takeaway from the raised concern as well, *however* there have been mass refactors both removing both simultaneous use of `rec` and `finalAttrs` (https://github.com/NixOS/nixpkgs/pull/414239) and I've seen the sentiment expressed that `let … in …` for `pname`, `version` etc. should be removed as well (https://github.com/NixOS/nixpkgs/pull/336172#issuecomment-3089566829).
I get the impression that these are treewide refactors for treewide refactor's sake to some extent and haven't engaged further.

I personally think `finalAttrs` + `rec` is maybe a little confusing, so I think `let` floating is the best solution.
