From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-required-mounts: correctly handle relative paths in symlink_targets()
Date: Tue, 17 Mar 2026 17:44:40 +0000
Message-ID: <500772.rc2948501748@nixpkgs.nixlore.dev>
In-Reply-To: <500772.patch.3b46d2340484@nixpkgs.nixlore.dev>
References: <500772@nixpkgs.nixlore.dev> <500772.patch.3b46d2340484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500772#discussion_r2948501748
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -49,14 +49,28 @@ class Pattern(TypedDict):
> [...]
> -            p = p / parent
> +    while p.is_symlink():
> +        target = p.readlink()
> +        if target.is_absolute():
> +            p = target
>          else:
> -            p = parent
> +            p = p.parent / target

this will not work. i have a branch with tests and other fixes online. i suggest we discuss that in a meeting this week to get on the same page because i have found multiple issues with the app. https://github.com/tfc/nixpkgs/tree/unwhack-nrm but i am currently still working on that, so expect changes in the next minutes
