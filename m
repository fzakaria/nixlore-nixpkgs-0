From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Mon, 16 Mar 2026 20:42:39 +0000
Message-ID: <493229.rc2942871547@nixpkgs.nixlore.dev>
In-Reply-To: <493229.rc2942765879@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.rc2942765879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2942871547
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -58,9 +62,36 @@ def to_attr(self, *attrs: str) -> str:
> [...]
> +        elif Path("/etc/nixos/system.nix").exists():
> +            if Path("/etc/nixos/default.nix").exists():
> +                logger.warning(
> +                    "Using /etc/nixos/system.nix, but a /etc/nixos/default.nix"
> +                    " file was also found. You should merge or delete one."
> +                )
> +            return cls(Path("/etc/nixos/system.nix"), attr)
> +        elif Path("default.nix").exists():

This case is even more problematic because it is very common for repositores to have `flake.nix` and `default.nix`, this is why I am interested here.
