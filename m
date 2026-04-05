From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Sun, 05 Apr 2026 07:18:20 +0000
Message-ID: <500971.rc3036525549@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc3035956611@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc3035956611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3036525549
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/nix_required_mounts.py
> @@ -0,0 +1,322 @@
> [...]
> +
> +        path = Path(path_str)
> +        if not (path.is_dir() or path.is_symlink()):
> +            continue
> +
> +        paths = [path]
> +        if path.is_dir():
> +            paths += [child for child in path.iterdir()]

i improved this now.

i assume that you are looking at this from the perspective that nix builders run this code on every derivation, leading to measurable overhead if this application turns out to be slow?
