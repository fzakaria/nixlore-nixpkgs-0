From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: 9.6.6-debian-binary for powerpc64le, too
Date: Tue, 24 Feb 2026 19:51:40 +0000
Message-ID: <489139.rc2849235485@nixpkgs.nixlore.dev>
In-Reply-To: <489139.rc2845788630@nixpkgs.nixlore.dev>
References: <489139@nixpkgs.nixlore.dev> <489139.rc2845788630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489139#discussion_r2849235485
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -89,15 +90,25 @@ in
> [...]
> +
> +      # No bindist, "borrowing" the GHC from Debian
> +      useDebianBinaryOr =
> +        pkg:
> +        if lib.meta.availableOn stdenv.hostPlatform ghc966DebianBinary then
> +          bb.packages.ghc966DebianBinary
> +        else
> +          pkg;

Other than that having to be `availableOn hostPlatform pkg.ghc`, which threw me for a moment, that seems like a good idea. :)
