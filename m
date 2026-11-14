From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] gnome: add cpe information
Date: Sat, 14 Nov 2026 09:15:37 +0000
Message-ID: <587903.rc4572751065@nixpkgs.nixlore.dev>
In-Reply-To: <587903.rc4570748965@nixpkgs.nixlore.dev>
References: <587903@nixpkgs.nixlore.dev> <587903.rc4570748965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587903#discussion_r4572751065
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-keyring/package.nix b/pkgs/by-name/gn/gnome-keyring/package.nix
> @@ -126,6 +126,9 @@ stdenv.mkDerivation (finalAttrs: {
>        # Some stragglers
>        lib.licenses.gpl2Plus
>      ];
> +    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnome" finalAttrs.version // {
> +      product = "gnome_keyring";

Yeah, I'm not sure about this one, neither is deprecated AFAICT. I only went for `gnome_keyring` off the fact that [search-vulns](https://search-vulns.com/?query=cpe%3A2.3%3Aa%3Agnome%3Agnome_keyring%3A*%3A*%3A*%3A*%3A*%3A*%3A*%3A*&is-good-product-id=false) can find all 4 CVEs for `gnome_keyring` but not for `gnome-keyring`. But whatever heuristic they use might of course be completely unrelated.
