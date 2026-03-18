From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Wed, 18 Mar 2026 23:01:51 +0000
Message-ID: <500971.rc2956713177@nixpkgs.nixlore.dev>
In-Reply-To: <500971.r3971356883@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.r3971356883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2956713177
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/src/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/src/nix_required_mounts.py
> @@ -49,15 +59,28 @@ class Pattern(TypedDict):
> [...]
> +            # we need to resolve paths before concatenation because of things like
> +            # $ ls -l /sys/dev/char/226:128/subsystem
> +            # ... /sys/dev/char/226:128/subsystem
> +            # -> ../../../../../../class/drm
> +            # see also test_path_dsicovery_resolve_rel_links
> +            #
> +            # Path(normpath(...)) needed to normalize `foo/../bar` to `bar`
> +            p = Path(os.path.normpath(p.parent.resolve() / parent))

Why is it not sufficient to always just do `p.absolute()`? I understand there are some nuances around normalization: https://docs.python.org/3/library/pathlib.html#comparison-to-the-os-and-os-path-modules
