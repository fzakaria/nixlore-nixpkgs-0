From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Mon, 30 Mar 2026 03:05:15 +0000
Message-ID: <500971.rc3007287383@nixpkgs.nixlore.dev>
In-Reply-To: <500971.r4027656479@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.r4027656479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3007287383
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

When we talked I believe we were agreeing we'd rather introduce a separate `storePaths` (random pitch: `verbatimPaths`?) input in the config for this? I'd be also fine with a list-of-structs instead of struct-of-lists spin on this. The initial implementation did rely on `builtins.storeDir` in some places I forget, so I'd rather drop `startswith("/nix/store")` and just have an explicit flag in the config.
