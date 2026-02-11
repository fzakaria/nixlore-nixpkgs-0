From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --diff argument
Date: Wed, 11 Feb 2026 11:20:56 +0000
Message-ID: <489208.rc2792732935@nixpkgs.nixlore.dev>
In-Reply-To: <489208.patch.e3a7e3dcf536@nixpkgs.nixlore.dev>
References: <489208@nixpkgs.nixlore.dev> <489208.patch.e3a7e3dcf536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489208#discussion_r2792732935
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
> @@ -321,6 +321,14 @@ def build_and_activate_system(
> [...]
>  
> +    if args.diff and args.action in (
> +        Action.SWITCH.value,
> +        Action.BOOT.value,
> +        Action.BUILD.value,
> +        Action.TEST.value
> +    ):
> +        nix.diff_closures(path_to_config)

The check for the `args.action` is unnecessary (unless I am missing something). We also need to make sure `/run/current-system` exists (e.g., otherwise this would fail the first system activation or when the user deletes the `/run/current-system` for fun). 

```suggestion
    current_config = Path("/run/current-system")
    if args.diff:
        if current_config.exists():
            nix.diff_closures(current_config=current_config, new_config=path_to_config, target_host=target_host)
        else:
            logger.warn(f"missing '{str(current_config)}', skipping configuration diff...")
```
