From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Mon, 30 Mar 2026 08:34:55 +0000
Message-ID: <500971.rc3008338752@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc3007292185@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc3007292185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3008338752
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/test_nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/test_nix_required_mounts.py
> @@ -0,0 +1,226 @@
> [...]
> +    a = {
> +        "onFeatures": ["feature_a", "feature_a1"],
> +        "paths": [str(root / "c")],
> +        "storePaths": [],
> +        "unsafeFollowSymlinks": True,
> +    }
> +
> +    assert path_closure(a) == pairs([root / "a", root / "b", root / "c"])

All the closure calculation is already relevant before even mentioning the concept of a "mount". Its domain is finding out what paths belong to a path when respecting all symlinks that are reachable/part of the folder structure.

Then, after we found that, we use it to mount it somewhere else.

However, i renamed it to `mount_closure` now, because the current implementation of htis function is inherently connected with host-guest translation functionality, which is only useful with concepts of mounts.
