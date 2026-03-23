From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] various: migrate cups drivers
Date: Mon, 23 Mar 2026 13:43:01 +0000
Message-ID: <500886.rc2975122761@nixpkgs.nixlore.dev>
In-Reply-To: <500886.patch.b0e964f016de@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev> <500886.patch.b0e964f016de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886#discussion_r2975122761
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brgenml1lpr/package.nix b/pkgs/by-name/br/brgenml1lpr/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +  cupsdeb = fetchurl {
> +    url = "https://download.brother.com/welcome/dlf102693/hl2260dcupswrapper-${version}.i386.deb";
> +    hash = "sha256-k6+ulZVoFTpEY6WJ9TO9Rzp2c4dwPqL3NY5/XYJpvOc=";
> +  };
> +in
> +pkgsi686Linux.stdenv.mkDerivation {
> +  pname = "cups-brother-hl2260d";

issue: this derivation should be that of `brgenml1lpr` as per its filename, not that of `cups-brother-hl2260d`.

question: why did we completely replace `brgenml1lpr` by this very specific `cups-brother-hl2260d` printer driver?
This driver supported most older MFC printers such as the one I currently own (MFC-7860DW)

~~UPDATE: it appears I mixed this package with <https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/br/brgenml1cupswrapper/package.nix#L115>, so above mention about MFC support is wrong. However, the name issue still stands.~~

UPDATE: Looked at code at previous location and indeed, it appears there really was a mixup as those download URL significantly changed from <https://download.brother.com/welcome/dlf101123/brgenml1lpr-${version}.i386.deb> to <https://download.brother.com/welcome/dlf102692/hl2260dlpr-${version}.i386.deb>. See <https://github.com/guylamar2006/nixpkgs/blob/5168bf7074d2a4969f2544fba59aaa9bfb0d3268/pkgs/misc/cups/drivers/brgenml1lpr/default.nix> for reference. `brgenml1lpr` is actually used as an input to `brgenml1cupswrapper`. As such, it should clearly not bring about a specific printer driver.
