From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks-packages-updater: normalize preserved licenses
Date: Thu, 17 Sep 2026 16:55:13 +0000
Message-ID: <564271.rc4039427438@nixpkgs.nixlore.dev>
In-Reply-To: <564271.rc4039191476@nixpkgs.nixlore.dev>
References: <564271@nixpkgs.nixlore.dev> <564271.rc4039191476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564271#discussion_r4039427438
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
> @@ -260,6 +260,8 @@ def generate_nix(self, results: list[tuple[LuaPlugin, str]], outfilename: str):
>              )
>              f.write(header2)
>              for plugin, nix_expr in results:
> +                # Preserved packages also need canonical license metadata.
> +                nix_expr = normalize_license_metadata(nix_expr)

it's not performance critical so you can keep it, just wanted to understand ty.
