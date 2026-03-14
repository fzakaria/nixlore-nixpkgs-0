From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Sat, 14 Mar 2026 22:44:33 +0000
Message-ID: <493229.rc2935930583@nixpkgs.nixlore.dev>
In-Reply-To: <493229.rc2935858165@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.rc2935858165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2935930583
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -58,9 +62,39 @@ def to_attr(self, *attrs: str) -> str:
> [...]
> +        elif Path("/etc/nixos/system.nix").exists():
> +            return cls(Path("/etc/nixos/system.nix"), attr)
> +        elif Path("default.nix").exists():
> +            # Backward compatibility
> +            logger.warning(
> +                "default.nix has been deprecated, please rename"
> +                " your file to system.nix to fix this warning."
> +            )

Most users that are adopting NixOS right now are arguably Flake users that will never to interact with `default.nix` vs `system.nix`. The only people this deprecation hurts are long time NixOS users that are still using classic Nix. I hope the number of people affected by `nixos-rebuild -A` inside a random directory will be small, because AFAIK it is a really niche option.

So I am still strongly against this deprecation. Remember in the end I am probably the most impacted person for those changes, I am going to be the first person being pinged by people complaining about those warnings.
