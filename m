From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: 9.6.6-debian-binary for powerpc64le, too
Date: Tue, 24 Feb 2026 10:04:44 +0000
Message-ID: <489139.rc2845788630@nixpkgs.nixlore.dev>
In-Reply-To: <489139.patch.5775639b12ac@nixpkgs.nixlore.dev>
References: <489139@nixpkgs.nixlore.dev> <489139.patch.5775639b12ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489139#discussion_r2845788630
X-GitHub-Login: wolfgangwalther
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

This reads like "use debian by default, fallback to others if not available" - which is not what we want. I know it actually doesn't do it, because the platforms for the debian bindist and the regular bindists don't overlap, but still...

How about we do something like `if availableOn hostPlatform pkg then pkg else if availableOn hostPlatform ghc966DebianBinary then ghc966DebianBinary`? Aka only fallback to debian if not otherwise available.
