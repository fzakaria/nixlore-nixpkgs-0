From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Mon, 30 Mar 2026 08:39:38 +0000
Message-ID: <500971.rc3008361145@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc3007287383@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc3007287383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3008361145
X-GitHub-Login: tfc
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

At first i thought the code would be prettier when we have `paths` and `storePaths`, but i have seen problems with that:

- it was too easy to enter paths incorrectly and get a bad user experience
- the closure calculation that happens at build time tended to mix up non-nix-store paths and nix-store-paths (not a fault here, it's just that this path splitting as a retrospectively integrated idea did not integrate well)

so i decided to go back to a single list of paths and filter them out. everything that starts with `/nix/store` is already part of a big pre-calculated closure. we don't need to walk any symlinks from those paths. so the current implementation filters them out.

You are right that we should not hardcode `/nix/store` as a prefix. before i fix that, i would like to resolve the discussion how to do this properly because i would like to make sure we have the same idea in mind.
by "explicit flag in the config", what exactly do you mean?
