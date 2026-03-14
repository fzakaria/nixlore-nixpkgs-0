From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Sat, 14 Mar 2026 23:09:47 +0000
Message-ID: <493229.rc2935957194@nixpkgs.nixlore.dev>
In-Reply-To: <493229.rc2935858165@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.rc2935858165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2935957194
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

I'm not sure I understand your argument: flake users and old time users with a /etc/nixos/configuration.nix are unaffected, ok. The only interested by the deprecation will be those already using `--attr` (without `--file`).
But I doubt that there are too many, considering that these options haven't been announced in the release notes nor are documented in the NixOS manual, and, as you said, the option is niche.

Anyway, I was worried that after system.nix is introduced, just running `nixos-rebuild` (with or without `--attr`) would wrongly pick default.nix files over /etc/nixos/system.nix, but it's not the case, because I gave lower priority to default.nix. So, it's not as bad as I thought.

Still, even if we decide not to deprecated default.nix, we should still warn if both /etc/nixos/{default.nix,system.nix} exist.
