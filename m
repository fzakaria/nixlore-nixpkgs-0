From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Mon, 13 Apr 2026 09:23:10 +0000
Message-ID: <508503.rc3072018916@nixpkgs.nixlore.dev>
In-Reply-To: <508503.patch.8a2b787de887@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.patch.8a2b787de887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3072018916
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -196,6 +196,46 @@ def from_parsed_args_groups(cls, args_groups: dict[str, Namespace]) -> Self:
> [...]
> +    file: str | None
> +    attr: str | None
> +    flake: str | bool | None
> +    install_bootloader: bool
> +    profile_name: str
> +    specialisation: str | None
> +    rollback: bool
> +    store_path: str | None

Continuing with https://github.com/NixOS/nixpkgs/pull/508503/changes#r3071827934 and the declarative flags idea, we could have
```suggestion
    store_path: Annotated[str | None, Validator(store_path_validator)]
```

And have:

```python
def store_path_validator(parser: argparse.Parser, args: argparse.Namespace) -> bool:
    if args.rollback:
        parser.error("--store-path and --rollback are mutually exclusive")
        return False
    if args.flake or args.file or args.attr:
        parser.error("--store-path cannot be used with --flake, --file, or --attr")
        return False
    if args.action not in (
        Action.SWITCH.value,
        Action.BOOT.value,
        Action.TEST.value,
        Action.DRY_ACTIVATE.value,
    ):
        parser.error(f"--store-path cannot be used with '{args.action}'")
        return False
    if args.flake is None:
        parser.error(f"--store-path cannot be used with '{action}'")
        return False
    if flake is None:
        # I would prefer not to have args mutated but I can't think a better solution for this particular case yet
        args.flake = False
        flake = False
    return True
```
