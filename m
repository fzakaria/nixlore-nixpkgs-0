From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-packages-updater: normalize license metadata
Date: Sun, 24 May 2026 20:38:53 +0000
Message-ID: <523736.rc3295270347@nixpkgs.nixlore.dev>
In-Reply-To: <523736.patch.5412d1d2918e@nixpkgs.nixlore.dev>
References: <523736@nixpkgs.nixlore.dev> <523736.patch.5412d1d2918e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523736#discussion_r3295270347
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
> @@ -105,6 +151,21 @@ def extract_rev(nix_expr: str) -> str | None:
> [...]
>  
> +def normalize_license_metadata(nix_expr: str) -> str:
> +    def replace(match: re.Match[str]) -> str:
> +        license_full_name = match.group("license")
> +        license_spdx_id = SPDX_LICENSE_NORMALIZATION.get(license_full_name)
> +        if license_spdx_id is None:
> +            return match.group(0)
> +        license_attr = SPDX_LICENSE_ATTRS.get(license_spdx_id)

cant we map directly in SPDX_LICENSE_NORMALIZATION ? what's the advantage of an indirection via SPDX_LICENSE_ATTRS ?
