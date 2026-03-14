From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Sat, 14 Mar 2026 21:36:08 +0000
Message-ID: <493229.rc2935858165@nixpkgs.nixlore.dev>
In-Reply-To: <493229.patch.5c562a3587bb@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.patch.5c562a3587bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2935858165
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

I would prefer not to deprecate the old `default.nix`, at least not for now.

The reason for that is that there are lots of people using the old method and expect it to be stable, and I am sure people will start complaining that they are getting a new warning message.
