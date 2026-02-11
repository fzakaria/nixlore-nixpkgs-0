From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --diff argument
Date: Wed, 11 Feb 2026 14:57:04 +0000
Message-ID: <489208.rc2793758610@nixpkgs.nixlore.dev>
In-Reply-To: <489208.rc2792732935@nixpkgs.nixlore.dev>
References: <489208@nixpkgs.nixlore.dev> <489208.rc2792732935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489208#discussion_r2793758610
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

> The user might assume it's the diff between the last vm they built, but it's of course still comparing to their current system.

Doesn't `nix diff-closures` print which are the 2 closures that it is diff'ing? E.g.:
```
<<< /run/current-system
>>> /nix/store/<something>
```
I think that is enough for most people to understand what is happening here.

> If you think this is good, we should change the warning I added in parse_args (src/nixos_rebuild/__init__.py:274) since it will no longer be just a no-op.

Yes please.
