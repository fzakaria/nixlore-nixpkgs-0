From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Sat, 04 Apr 2026 12:10:06 +0000
Message-ID: <500971.rc3035514876@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc3007287383@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc3007287383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3035514876
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/nix_required_mounts.py
> @@ -0,0 +1,325 @@
> [...]
> +    those paths. Most of them are 1:1.
> +    """
> +    # All nix store paths have been statically calculated before.
> +    # There is no need to look into them or add anything
> +    store_paths = [
> +        p
> +        for p in pattern["paths"]
> +        if isinstance(p, PathString) and p.startswith("/nix/store")

> by "explicit flag in the config", what exactly do you mean?

Any interface that makes the user explicitly say "this path is safe and you shouldn't do anything beyond mounting it as is", or explicitly say "this path contains weird symlinks, do magic and make them work", or explicitly say "this path is a nix store path and I didn't include the closure, please compute the requisites", etc
