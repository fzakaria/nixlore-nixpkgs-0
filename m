From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Tue, 14 Apr 2026 10:34:28 +0000
Message-ID: <508503.rc3078819893@nixpkgs.nixlore.dev>
In-Reply-To: <508503.rc3071895173@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.rc3071895173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3078819893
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

> Of course, this has the problem that build failures in pydantic would also cause nixos-rebuild-ng to fail...

Yes, I would like to avoid having any external dependencies in `nixos-rebuild-ng` unless they're strictly necessary, and I would argue that while having typed CLI arguments is a nice to have it is not in the "strictly necessary" argument.

I could see we adding a dependency in `pydantic` if it was optional: e.g., only necessary for the `nixos-rebuild-ng.tests.linters` to work correctly, but in runtime if it is missing nothing happens. I think this would need some pydantic stubs though.

> Also, I'm not sure how the replaced_by would work when a flag gets deprecated and gets replaced by two new flags.

Maybe use a dict instead?

```python
install_grub = Annotated[bool, Deprecated(replacements={"install_bootloader": True}, message="...")]
ask_sudo_password = Annotated[bool, Deprecated(replacements={"ask_password": True, "privileged": True}, message=None)] # I would prefer not to warn for this flag, it is already explicit and does exactly what the user wants here
```

The idea of the `replacements` is just to replace the:

```python
if args.install_grub:
    args.install_bootloader = True
```
