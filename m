From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Mon, 16 Mar 2026 20:19:20 +0000
Message-ID: <493229.rc2942764061@nixpkgs.nixlore.dev>
In-Reply-To: <493229.patch.5c562a3587bb@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.patch.5c562a3587bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2942764061
X-GitHub-Login: thiagokokada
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

Didn't we agree to remove this?
