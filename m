From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Tue, 17 Mar 2026 06:31:32 +0000
Message-ID: <493229.rc2944678424@nixpkgs.nixlore.dev>
In-Reply-To: <493229.rc2942760983@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.rc2942760983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2944678424
X-GitHub-Login: rnhmjoj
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

> Do we do something similar to Flake systems (that is, if the user doesn't pass --flake and is in a directory that has a flake.nix, do we try to load it?)

No, the only flake implicitly loaded should be /etc/nixos/flake.nix.

> If yes, what happens if we have both flake.nix and system.nix in the same directory?

system.nix is loaded.

> I would prefer to keep only the --file and /etc/nixos instead, but I am open to change my opinion here.

The idea (see https://github.com/NixOS/nixpkgs/pull/333788) is to have `nixos-rebuild` behave like `nix-build` to avoid confusion, so it should load a `system.nix` even if unprompted.
