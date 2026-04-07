From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Tue, 07 Apr 2026 17:45:11 +0000
Message-ID: <500971.rc3046860568@nixpkgs.nixlore.dev>
In-Reply-To: <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3046860568
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -49,154 +53,274 @@ class Pattern(TypedDict):
> [...]
> +def mount_closure(pattern: Pattern) -> list[tuple[PathString, PathString]]:
> +    """
> +    This function extracts all paths from a pattern into the following:
> +    - list of nix store paths
> +    - host/hardware specific paths (anything outside the nix store)
> +    - translations from host to guest (necessary for some non-NixOS hosts)
> +
> +    As the host paths are often multiple levels of symlinks, these can to be

Non-blocker: "can to be"
