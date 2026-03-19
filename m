From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Thu, 19 Mar 2026 09:46:52 +0000
Message-ID: <500971.rc2958913795@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc2956713177@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc2956713177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2958913795
X-GitHub-Login: tfc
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

.absolute() does not resolve the `..` part.
