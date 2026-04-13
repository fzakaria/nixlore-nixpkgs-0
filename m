From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Mon, 13 Apr 2026 08:59:47 +0000
Message-ID: <508503.rc3071895173@nixpkgs.nixlore.dev>
In-Reply-To: <508503.patch.8a2b787de887@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.patch.8a2b787de887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3071895173
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -196,6 +196,46 @@ def from_parsed_args_groups(cls, args_groups: dict[str, Namespace]) -> Self:
> [...]
> +    action: Action | None
> +
> +    # Deprecated options
> +    install_grub: bool
> +    use_remote_sudo: bool
> +    no_ssh_tty: bool
> +    fast: bool
> +    no_build_nix: bool

What you think if we implemented a new `Deprecated` class? We could use [`typing.Annotated`](https://docs.python.org/3/library/typing.html#typing.Annotated) and have something like:

```suggestion
    install_grub = Annotated[bool, Deprecated(replaced_by="install_bootloader", message="--install-grub is deprecated, use --install-bootloader instead")]
    use_remote_sudo = Annotated[bool, Deprecated(replaced_by="sudo", message="--install-grub is deprecated, use --install-bootloader instead")]
    no_ssh_tty: bool = Annotated[bool, Deprecated(message="--no-ssh-tty is deprecated, SSH's TTY is never used anymore")]
    fast: bool = Annotated[bool, Deprecated(replaced_by="no_reexec", message="--fast is deprecated, use --no-reexec instead")]
    no_build_nix: bool = = Annotated[bool, Deprecated(message="--no-build-nix is deprecated, we do not build nix anymore")]
```

BTW, we could also make message optional at least when `replaced_by` is passed, but I think this could overly complicate the code without too much benefits (we would probably still want to have custom error messages in a few cases even when using `replaced_by`).

Anyway, feel free to say what you think.
