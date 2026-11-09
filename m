From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cabal-gild: add top-level attribute, add tfausak as maintainer
Date: Mon, 09 Nov 2026 19:26:00 +0000
Message-ID: <579257.rc4516988607@nixpkgs.nixlore.dev>
In-Reply-To: <579257.rc4513423245@nixpkgs.nixlore.dev>
References: <579257@nixpkgs.nixlore.dev> <579257.rc4513423245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579257#discussion_r4516988607
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3549,6 +3549,11 @@ with pkgs;
>  
>    hscolour = haskell.lib.compose.justStaticExecutables haskellPackages.hscolour;
>  
> +  cabal-gild = (haskell.lib.compose.justStaticExecutables haskellPackages.cabal-gild).overrideAttrs {
> +    strictDeps = true;
> +    __structuredAttrs = true;

Ah. I guess this is really then an issue with the haskell package builder or with `justStaticExecutables`. I can understand that you wouldn't want to fix all top level haskell executables exposed that way, but I'd find it quite ugly to work around that check just here.
