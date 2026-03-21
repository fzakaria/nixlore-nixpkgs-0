From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Sat, 21 Mar 2026 09:08:36 +0000
Message-ID: <493229.rc2969351058@nixpkgs.nixlore.dev>
In-Reply-To: <493229.rc2953537693@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.rc2953537693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2969351058
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -58,9 +62,36 @@ def to_attr(self, *attrs: str) -> str:
> [...]
> +        if file:
> +            return cls(Path(file), attr)
> +        elif Path("system.nix").exists():
> +            return cls(Path("system.nix"), attr)
> +        elif nix.find_file("nixos-system"):
> +            return cls("<nixos-system>", attr)
> +        elif Path("/etc/nixos/system.nix").exists():
> +            if Path("/etc/nixos/default.nix").exists():

Removed.
