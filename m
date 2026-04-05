From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Sun, 05 Apr 2026 07:03:56 +0000
Message-ID: <500971.rc3036513556@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc3035958298@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc3035958298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3036513556
X-GitHub-Login: tfc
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

sorry why would we throw functions together? that would make the code less testable.
we could make the application one big function (which it basically was), but i don't see the advantage of that, it doesn't really get simpler, easier to understand, or faster by that?
