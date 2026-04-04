From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Sat, 04 Apr 2026 19:32:55 +0000
Message-ID: <500971.rc3035958298@nixpkgs.nixlore.dev>
In-Reply-To: <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3035958298
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -0,0 +1,322 @@
> [...]
> +            continue
> +
> +        paths = [path]
> +        if path.is_dir():
> +            paths += [child for child in path.iterdir()]
> +
> +        for child in paths:
> +            for parent in symlink_targets(child):

begins to look like `discover_reachable_paths` and `symlink_targets` could be one function, just with a flag for whether to descend into directories
