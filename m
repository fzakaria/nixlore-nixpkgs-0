From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Wed, 18 Mar 2026 16:13:57 +0000
Message-ID: <500971.rc2954617415@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc2954337722@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc2954337722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2954617415
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -100,6 +125,73 @@ def validate_mounts(pattern: Pattern) -> List[Tuple[PathString, PathString, bool
> [...]
> +        return inputs
> +
> +    sorted_inputs = sorted(inputs)
> +    pruned = [sorted_inputs[0]]
> +
> +    for current in sorted_inputs[1:]:
> +        last_kept = Path(pruned[-1][0])
> +        if not Path(current[0]).is_relative_to(last_kept):

Everything would be much shorter if we didn't have the `host=guest` stuff.
