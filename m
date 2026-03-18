From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Wed, 18 Mar 2026 12:43:18 +0000
Message-ID: <500971.rc2953191323@nixpkgs.nixlore.dev>
In-Reply-To: <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2953191323
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -51,13 +61,22 @@ class Pattern(TypedDict):
>  
>  def symlink_parents(p: Path) -> List[Path]:

Maybe add a comment clarifying what this function does, along the lines of:

```python
"""Traverses a chain of symlinks to collect every intermediate path up to the final destination."""
```

Alternatively, we could call the function `resolve_symlink_targets` or `get_symlink_chain` (and the local variable `target` instead of ~`parent`~). As I see it, it has more to do with symlink targets than with actual path parents (as in `p.parent` or `p/..`).
