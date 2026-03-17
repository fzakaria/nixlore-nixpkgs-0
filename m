From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Tue, 17 Mar 2026 09:24:16 +0000
Message-ID: <493229.rc2945423815@nixpkgs.nixlore.dev>
In-Reply-To: <493229.rc2942760983@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.rc2942760983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2945423815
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

I read the original PR, I am against this because this will again make `nixos-rebuild-ng` non-symetrical between Flakes and non-Flakes and inconsistent: you say that this is similar to what `nix-build` does (e.g. load `defaukt.nix` vs `system.nix`), but `nix build` would also load `package.<system>.default` for `flakes.nix` in the current directory but as you said right now we do nothing similar in `nixos-rebuild-ng`.

So I think keeping the behavior of loading `/etc/nixos/system.nix` fine, and also by passing `--file` of course. We could even drop `/etc/nixos/default.nix` since this was never support anyway (this should reduce the deprecation concerns). But this behavior of loading the file from the current directory implicitly I disagree.
