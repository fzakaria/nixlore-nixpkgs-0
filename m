From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Sun, 05 Apr 2026 07:00:38 +0000
Message-ID: <500971.rc3036510858@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc3035951517@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc3035951517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3036510858
X-GitHub-Login: tfc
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

yes it's significant and explains why we need the `resolve` and this is the *literal* output of the `ls -l` command.
