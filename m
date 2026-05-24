From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-packages-updater: normalize license metadata
Date: Sun, 24 May 2026 20:17:16 +0000
Message-ID: <523736.rc3295246083@nixpkgs.nixlore.dev>
In-Reply-To: <523736.rc3295218653@nixpkgs.nixlore.dev>
References: <523736@nixpkgs.nixlore.dev> <523736.rc3295218653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523736#discussion_r3295246083
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
> @@ -105,6 +135,19 @@ def extract_rev(nix_expr: str) -> str | None:
> [...]
> +    def replace(match: re.Match[str]) -> str:
> +        license_full_name = match.group("license")
> +        license_spdx_id = SPDX_LICENSE_NORMALIZATION.get(license_full_name)
> +        if license_spdx_id is None:
> +            return match.group(0)
> +        indent = match.group("indent")
> +        spdx_id = json.dumps(license_spdx_id)
> +        return f"{indent}license = lib.meta.getLicenseFromSpdxId {spdx_id};"

> this could be done directly in luarocks2nix but now that we have this PR, let's use it :)

Yeah, I didn't think about that since I haven't touched that repo really. But, it might be a nice cleanup there if we continue to maintain it. I just never know what's going on with branches there lol
