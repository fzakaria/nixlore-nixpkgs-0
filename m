From: "0xf09f95b4" <0xf09f95b4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: add meta.identifier.cpeParts to a batch of packages
Date: Mon, 16 Feb 2026 16:04:37 +0000
Message-ID: <491053.rc2813135394@nixpkgs.nixlore.dev>
In-Reply-To: <491053.patch.22ca96f3a9d9@nixpkgs.nixlore.dev>
References: <491053@nixpkgs.nixlore.dev> <491053.patch.22ca96f3a9d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491053#discussion_r2813135394
X-GitHub-Login: 0xf09f95b4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
> @@ -135,6 +135,9 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.bsd3;
>      maintainers = with lib.maintainers; [ mdaniels5757 ];
>      platforms = lib.platforms.linux;
> +    # TODO: new CPEs will probably have a different vendor.
> +    # Update when that happens
> +    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "debian" finalAttrs.version;

Should this be `shadow_project:shadow` already?

[cpe:2.3:a:shadow_project:shadow:*:*:*:*:*:*:*:*](https://nvd.nist.gov/products/cpe/search/results?namingFormat=2.3&orderBy=CPEURI&keyword=cpe%3A2.3%3Aa%3Ashadow_project%3Ashadow&status=FINAL%2CDEPRECATED&startIndex=40) seems to go all the way up to `4.13` (with the most recent CVE referencing it in 2023: https://nvd.nist.gov/vuln/detail/CVE-2023-29383).

[debian:shadow](https://nvd.nist.gov/products/cpe/search/results?namingFormat=2.3&orderBy=CPEURI&keyword=cpe%3A2.3%3Aa%3Adebian%3Ashadow&status=FINAL%2CDEPRECATED&startIndex=40) seems to only go up to `4.8`.

`nixpkgs` is shipping `4.18`. See also [repology](https://repology.org/project/shadow/cves) (thanks @jopejoe1).
