From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Mon, 06 Apr 2026 20:10:47 +0000
Message-ID: <500971.rc3041450371@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc3035956611@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc3035956611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3041450371
X-GitHub-Login: SomeoneSerge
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

> i assume that you are looking at this from the perspective that nix builders run this code on every derivation, leading to measurable overhead if this application turns out to be slow?

Sure, running-on-each-build is a thing, though it shouldn't be "measurable". This was more of a hygiene thing, just stood out before I could form an opinion about the function's overall structure
