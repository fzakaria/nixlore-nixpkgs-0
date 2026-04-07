From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Tue, 07 Apr 2026 17:42:52 +0000
Message-ID: <500971.rc3046848277@nixpkgs.nixlore.dev>
In-Reply-To: <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3046848277
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -49,154 +53,274 @@ class Pattern(TypedDict):
> [...]
> -    mounts: List[Tuple[PathString, PathString]] = []
> +    return sum(map(symlink_targets, path_gen), [])
> +
> +
> +def symlink_targets_deep(
> +    inputs: Iterable[PathString], follow_symlinks: bool
> +) -> list[PathString]:
> +    """Walks the file system tree and discovers all (via symlinks) reachable paths"""

Non-blocker: docstring out of sync with the name
