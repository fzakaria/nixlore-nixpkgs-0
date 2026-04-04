From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Sat, 04 Apr 2026 19:25:53 +0000
Message-ID: <500971.rc3035951517@nixpkgs.nixlore.dev>
In-Reply-To: <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3035951517
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -0,0 +1,322 @@
> [...]
> +        target = p.readlink()
> +        if target.is_absolute():
> +            p = target
> +        else:
> +            # we need to resolve paths before concatenation because of things like
> +            # $ ls -l /sys/dev/char/226:128/subsystem
> +            # ... /sys/dev/char/226:128/subsystem
> +            # -> ../../../../../../class/drm

Shouldn't there by a `sys/` before `class/`? Because if not, it's significant and explains how `resolve(x)` matters in `resolve(x)+y` from our discussion
