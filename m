From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3.pkgs.{numpy: 2.3.5 -> 2.4.1, scipy: 1.16.3 -> 1.17.0}
Date: Sun, 11 Jan 2026 10:49:54 +0000
Message-ID: <477443.rc2679433967@nixpkgs.nixlore.dev>
In-Reply-To: <477443.rc2679384523@nixpkgs.nixlore.dev>
References: <477443@nixpkgs.nixlore.dev> <477443.rc2679384523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477443#discussion_r2679433967
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -229,26 +200,53 @@ buildPythonPackage {
> [...]
> +      ecg = "1bwbjp43b7znnwha5hv6wiz3g0bhwrpqpi75s12zidxrbwvd62pj";
> +      face = "11i8x29h80y7hhyqhil1fg8mxag5f827g33lhnsf44qk116hp2wx";
> +    };
> +    datasets = lib.mapAttrs (
> +      d: hash:
> +      fetchurl {
> +        url = "https://raw.githubusercontent.com/scipy/dataset-${d}/main/${d}.dat";
> +        sha256 = hash;

Well, the hashes used there are specified without a `sha256` prefix, and are in base 16 and not base 64, so using `sha256 = ` was needed and `hash` would have not worked. I used these hash formats because `nix-prefetch-url` defaults to this format. But now since I tailored the maintainers of this expression to update the hashes manually, using the `sha256-` prefixed base 64 hash format, is indeed OK, and I can `inherit hash` as you suggested.
