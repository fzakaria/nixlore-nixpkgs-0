From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Tue, 17 Mar 2026 06:31:01 +0000
Message-ID: <493229.rc2944676734@nixpkgs.nixlore.dev>
In-Reply-To: <493229.rc2942764061@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.rc2942764061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2944676734
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -58,9 +62,36 @@ def to_attr(self, *attrs: str) -> str:
> [...]
> +        elif Path("system.nix").exists():
> +            return cls(Path("system.nix"), attr)
> +        elif nix.find_file("nixos-system"):
> +            return cls("<nixos-system>", attr)
> +        elif Path("/etc/nixos/system.nix").exists():
> +            if Path("/etc/nixos/default.nix").exists():
> +                logger.warning(
> +                    "Using /etc/nixos/system.nix, but a /etc/nixos/default.nix"

> Still, even if we decide not to deprecated default.nix, we should still warn if both /etc/nixos/{default.nix,system.nix} exist.
> 
> > That is fair.

This is the case where both file exists and there is an ambiguity.
