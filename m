From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Tue, 07 Apr 2026 17:40:45 +0000
Message-ID: <500971.rc3046838365@nixpkgs.nixlore.dev>
In-Reply-To: <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3046838365
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -49,154 +53,274 @@ class Pattern(TypedDict):
> [...]
> +        )
> +
> +    # Without structuredAttrs, requiredSystemFeatures is a space-separated string in env.
> +    return set(drv_env.get("requiredSystemFeatures", "").split())
> +
> +
> +def expand_globs(paths: list[PathString]) -> list[PathString]:
> +    """expands all existing paths from globbed paths like bash would"""

Non-blocker: customary (pep8 or something) to use active voice ("expands" v. "expand", "traverses" v. "traverse")
