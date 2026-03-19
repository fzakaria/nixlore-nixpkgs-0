From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Thu, 19 Mar 2026 18:57:59 +0000
Message-ID: <500971.rc2962101219@nixpkgs.nixlore.dev>
In-Reply-To: <500971.r3977319570@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.r3977319570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2962101219
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/src/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/src/nix_required_mounts.py
> @@ -49,15 +59,28 @@ class Pattern(TypedDict):
> [...]
> +        if parent.is_absolute():
>              p = parent
> +        else:
> +            # we need to resolve paths before concatenation because of things like
> +            # $ ls -l /sys/dev/char/226:128/subsystem
> +            # ... /sys/dev/char/226:128/subsystem
> +            # -> ../../../../../../class/drm
> +            # see also test_path_dsicovery_resolve_rel_links

nit:


```suggestion
            # see also test_path_discovery_resolve_rel_links
```
