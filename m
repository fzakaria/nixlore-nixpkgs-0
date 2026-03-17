From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Tue, 17 Mar 2026 21:11:22 +0000
Message-ID: <493229.rc2949593049@nixpkgs.nixlore.dev>
In-Reply-To: <493229.rc2942760983@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.rc2942760983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2949593049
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

> I don't think this comparison makes sense: nix build is an experimental flake-only command, it only loads a flake.nix (technically nix has a --file, but it's seriously broken for non-flakes) and it ignores default.nix.

We can argue here if it makes sense or not but I don't think it is very productive. The fact that `nix build` is "experimental" doesn't really matter IMO, considering Flakes is probably more used then classic Nix nowadays.

> Does this even make sense for flakes? A flake.nix can contain a NixOS configuration but it's more general, while system.nix specifically holds a NixOS system.

If it makes sense for non Flakes it makes sense for Flakes, again the feature set should be ortogonal.

Also, let's go back to `nix build`: it does build the `packages.<system>.default` if a `flake.nix` exist in the current directory and no parameters are passed. So yes, IMO it makes lots of sense to also do the same for `nixos-rebuild`, if the argument here to do it for `system.nix` is "this is similar to what `nix-build` do".

> Still, doing so kind of defeats the purpose of the original PR, which is making nixos-rebuild behave like nix-build.

I can only optinate about the changes in `nixos-rebuild`, but again, this whole "implicitly load a file from the current directory" seems a way to at least break a few existing systems.

I can definitely imagine someone having an update script that expects to load their configuration from `/etc/nixos` suddenly failing because they mistakenly run this from a directory that includes a `system.nix` or `default.nix` file.
