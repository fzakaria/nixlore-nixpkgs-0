From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3.pkgs.{numpy: 2.3.5 -> 2.4.1, scipy: 1.16.3 -> 1.17.0}
Date: Sun, 11 Jan 2026 09:37:04 +0000
Message-ID: <477443.rc2679384523@nixpkgs.nixlore.dev>
In-Reply-To: <477443.patch.4467948a3e7f@nixpkgs.nixlore.dev>
References: <477443@nixpkgs.nixlore.dev> <477443.patch.4467948a3e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477443#discussion_r2679384523
X-GitHub-Login: SuperSandro2000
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

```suggestion
        inherit hash;
```
