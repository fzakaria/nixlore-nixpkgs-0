From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Sat, 14 Mar 2026 22:38:02 +0000
Message-ID: <493229.rc2935923187@nixpkgs.nixlore.dev>
In-Reply-To: <493229.rc2935858165@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.rc2935858165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2935923187
X-GitHub-Login: rnhmjoj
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

I generally try hard to avoid nagging users with warnings and pointless renames, but I think in this case it's warranted. Using default.nix for NixOS is a really bad idea: beside overloading `default.nix` even more, if I happen to be in a directory with a random `default.nix` file, `nixos-rebuild -A` will now try to use this over /etc/nixos/system.nix and fail.

So, I would try to deprecate this as soon as possible, to prevent even people from discovering it and start using it. Unfortunately we couldn't do this before `--file/--attr` got stabilised, but it hasn't existed for a long time (just two NixOS releases?).
