From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Tue, 17 Mar 2026 20:42:29 +0000
Message-ID: <493229.rc2949460427@nixpkgs.nixlore.dev>
In-Reply-To: <493229.rc2942760983@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.rc2942760983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2949460427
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

> this will again make nixos-rebuild-ng non-symetrical between Flakes and non-Flakes and inconsistent: you say that this is similar to what nix-build does (e.g. load defaukt.nix vs system.nix), but nix build

I don't think this comparison makes sense: `nix build` is an experimental flake-only command, it only loads a flake.nix (technically `nix` has a `--file`, but it's seriously broken for non-flakes) and it ignores default.nix.

> If we want to add this behavior of loading the config from the current directory, IMO this needs to be implemented in both Flakes and non-Flakes in a separate PR.

Does this even make sense for flakes? A flake.nix can contain a NixOS configuration but it's more general, while system.nix specifically holds a NixOS system.

Anyway, I don't feel too strongly about dropping this because I'm only interested in the global system.nix: if you insists I will not implement it for now. Still, doing so kind of defeats the purpose of the original PR, which is making `nixos-rebuild` behave like `nix-build`.
