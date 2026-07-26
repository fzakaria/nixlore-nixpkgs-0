From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-add: update patch
Date: Sun, 26 Jul 2026 22:36:44 +0000
Message-ID: <543503.rc3653591827@nixpkgs.nixlore.dev>
In-Reply-To: <543503.rc3652133479@nixpkgs.nixlore.dev>
References: <543503@nixpkgs.nixlore.dev> <543503.rc3652133479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543503#discussion_r3653591827
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -25,6 +25,7 @@
>  # not work.
>  # keep-sorted start skip_lines=1 case=no numeric=yes
>  default-package-overrides:
> +  - cabal-add == 0.2

I didn't quite understand where the inconsistency was coming from but good thing you asked because it made me dig deeper. Turns out `cabal-add` 0.2.1 adds a dependency on `cabal-install` itself !! 
`haskellPackages.cabal-install` is 3.16 (as are its `Cabal*` deps) but the `Cabal*` libs that come with GHC 9.12 are 3.14.

I kept 0.2.1 here and fixed HLS on https://github.com/NixOS/nixpkgs/pull/546105
