From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Tue, 26 May 2026 22:51:53 +0000
Message-ID: <454333.rc3307319054@nixpkgs.nixlore.dev>
In-Reply-To: <454333.rc3306996220@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev> <454333.rc3306996220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#discussion_r3307319054
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/popt/package.nix b/pkgs/by-name/po/popt/package.nix
> @@ -60,5 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = with lib.maintainers; [ qyliss ];
>      license = lib.licenses.mit;
>      platforms = lib.platforms.unix;
> +    identifiers.purlParts = {
> +      type = "github";
> +      spec = "rpm-software-management/popt@popt-${finalAttrs.version}-release";
> +    };

> Why is the `purl` on the package here rather than on the `src`?

The purl is on the popt package because we manually encoded this knowledge. The purl is not on the hub package because we didn't specify it explicitly. In a lot of cases, unless otherwise specified, likely the purl of the package can be derived from the purl of the source, and the purl of the source can be derived from the fetcher. However, we didn't want to bake that assumption into nixpkgs yet: for various reasons it seemed better / more conservative / more precise to leave that up to whatever tool will be consuming these identifiers.

> My current head-canon, especially since there is pkg:deb/* and other misc. provenances, is that PURLs are supposed to represent the _provenance_ of an artifact, rather than what "logical" package something is

I'd say it's actually more about 'logical' 'identity' than 'provenance', though indeed they get mixed up somewhat.

> A PURL for a derivation might really should probably be a pkg:nix/drv@... or something or other representing the provenance in a faithful-enough manner. No?

My thinking is we might indeed want `pkg:nix/drv` Purls at some point (https://github.com/package-url/purl-spec/pull/314), but the 'meta' should contain the identification of the package as it's 'known' - similar to how the 'website' field is not the website of the derivation but the website of the software represented by the derivation.
