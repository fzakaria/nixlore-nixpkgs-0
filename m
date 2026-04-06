From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Mon, 06 Apr 2026 20:04:14 +0000
Message-ID: <500971.rc3041423121@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc3035958298@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc3035958298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3041423121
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

>  it doesn't really get simpler, easier to understand

Of course it would, precisely because the two are so easy to conflate, which makes the combined cognitive load higher that the sum of the two... Nonetheless, I'll see if we can merge this as is
