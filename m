From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Thu, 19 Mar 2026 01:36:59 +0000
Message-ID: <500971.rc2957221106@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc2954382853@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc2954382853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2957221106
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -100,6 +125,73 @@ def validate_mounts(pattern: Pattern) -> List[Tuple[PathString, PathString, bool
> [...]
> +
> +        for child in paths:
> +            for parent in symlink_parents(child):
> +                parent_str = parent.absolute().as_posix()
> +                if all(
> +                    not parent.absolute().is_relative_to(existing_path)
> +                    for existing_path, _ in unique_mounts
> +                ):

This comment was meant to be here, github tracking email replies is broken: https://github.com/NixOS/nixpkgs/pull/500971#issuecomment-4085151298

> But you sort it between discovering and grouping?
