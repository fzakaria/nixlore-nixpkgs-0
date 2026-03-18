From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Wed, 18 Mar 2026 07:00:03 +0000
Message-ID: <493229.rc2951334066@nixpkgs.nixlore.dev>
In-Reply-To: <493229.rc2942760983@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.rc2942760983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2951334066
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

> If it makes sense for non Flakes it makes sense for Flakes, again the feature set should be ortogonal.

The point I'm making is that a flake.nix is more likely to hold non-NixOS stuff, while system.nix is guaranteed to be a NixOS system (default.nix is equally bad in this regard and I would have deprecated it). So, by reading a flake.nix by default you increase the chance of loading an unrelated file. Unless... we evaluate it and check if it contains some NixOS configurations. Having `nixos-rebuild` pick a flake.nix over system.nix and the immediately fail because it doesn't contain a NixOS configuration would be pretty stupid.

> Also, let's go back to nix build: it does build the packages.<system>.default if a flake.nix

It would have helped us if `nix build` had handled both flakes and non-flakes. I wonder what the `nix` command would do once it's fully stabilised. Probably it will load both but give flake.nix priority over default.nix.
