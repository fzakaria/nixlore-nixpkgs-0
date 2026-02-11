From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --diff argument
Date: Wed, 11 Feb 2026 15:03:41 +0000
Message-ID: <489208.rc2793794080@nixpkgs.nixlore.dev>
In-Reply-To: <489208.rc2792732935@nixpkgs.nixlore.dev>
References: <489208@nixpkgs.nixlore.dev> <489208.rc2792732935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489208#discussion_r2793794080
X-GitHub-Login: Elec3137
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

> Doesn't `nix diff-closures` print which are the 2 closures that it is diff'ing? E.g.:
>
> ```
> <<< /run/current-system
> >>> /nix/store/<something>
> ```
It looks like it doesn't; you might be confusing it with [`nvd`](https://git.sr.ht/~khumba/nvd) here, which seems to do that. Unfortunately `nvd` is about 60 times as slow in my testing, so it's not appropriate for this. We can trivially print something like that out in `nixos-rebuild` though.
