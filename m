From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Fri, 20 Mar 2026 12:20:15 +0000
Message-ID: <500971.rc2965467283@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc2956736913@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc2956736913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2965467283
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/src/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/src/nix_required_mounts.py
> @@ -49,15 +59,28 @@ class Pattern(TypedDict):
>  parser.add_argument("-v", "--verbose", action="count", default=0)
>  
>  
> -def symlink_parents(p: Path) -> List[Path]:
> +def symlink_paths_closure(p: Path) -> List[Path]:
> +    """Traverses a chain of symlinks to collect every intermediate path up to the final destination."""

> That's not the same scenario.

Right, misreading on my part
