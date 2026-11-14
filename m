From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] gnome: add cpe information
Date: Sat, 14 Nov 2026 18:57:36 +0000
Message-ID: <587903.rc4575198219@nixpkgs.nixlore.dev>
In-Reply-To: <587903.rc4570748965@nixpkgs.nixlore.dev>
References: <587903@nixpkgs.nixlore.dev> <587903.rc4570748965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587903#discussion_r4575198219
X-GitHub-Login: RossSmyth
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

NVD shows 165 records for `gnome_keyring` https://nvd.nist.gov/products/cpe/search/results?keyword=cpe:2.3:a:gnome:gnome_keyring with the latest for 3.12.2

And 172 records for `gnome-keyring` https://nvd.nist.gov/products/cpe/search/results?keyword=cpe:2.3:a:gnome:gnome-keyring latest being for 3.12.2

Checked out a few of the CPEs and the CVEs for the same versions are different. This is unfortunate. Upstream should be asked to sort this out.
