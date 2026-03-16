From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Mon, 16 Mar 2026 20:18:41 +0000
Message-ID: <493229.rc2942760983@nixpkgs.nixlore.dev>
In-Reply-To: <493229.patch.5c562a3587bb@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.patch.5c562a3587bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2942760983
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -58,9 +62,36 @@ def to_attr(self, *attrs: str) -> str:
> [...]
> +        #   4. /etc/nixos/system.nix
> +        #
> +        # If none are present, fall back to <nixpkgs/nixos>,
> +        # which uses the channel and configuration.nix file.
> +        if file:
> +            return cls(Path(file), attr)
> +        elif Path("system.nix").exists():
> +            return cls(Path("system.nix"), attr)

I find this behavior slightly too magical. I have some questions:
- Do we do something similar to Flake systems (that is, if the user doesn't pass `--flake` and is in a directory that has a `flake.nix`, do we try to load it?)
- If yes, what happens if we have both `flake.nix` and `system.nix` in the same directory?

I would prefer to keep only the `--file` and `/etc/nixos` instead, but I am open to change my opinion here.

P.S.: I may eventually confirm point 1 myself, it is just that tomorrow is a holiday and I definitely need it and I am writing this review from my smartphone.
