From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Sat, 09 Aug 2025 13:06:00 +0000
Message-ID: <428670.rc2264701576@nixpkgs.nixlore.dev>
In-Reply-To: <428670.r3102950335@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.r3102950335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2264701576
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-workforce-840-series/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "epson-inkjet-printer-workforce-840-series";
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    # NOTE: Don't forget to update the webarchive link too!
> +    urls = [
> +      "https://download.ebz.epson.net/dsc/op/stable/SRPMS/${pname}-${version}-1lsb3.2.src.rpm"

```suggestion
      "https://download.ebz.epson.net/dsc/op/stable/SRPMS/epson-inkjet-printer-workforce-840-series-${finalAttrs.version}-1lsb3.2.src.rpm"
```
Avoid interpolating the `pname` attribute. Ideally, a downstream user can change the `pname` attribute using `overrideAttrs` without altering the output of the derivation in any way.

Please also remove other uses of `pname` in the rest of the derivation.
