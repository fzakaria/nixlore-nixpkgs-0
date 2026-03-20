From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Fri, 20 Mar 2026 08:51:36 +0000
Message-ID: <500971.rc2964627260@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc2956736913@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc2956736913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2964627260
X-GitHub-Login: tfc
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

> https://github.com/NixOS/nixpkgs/pull/500772/changes#diff-35d8b1262a71dac56c8aefaabee843c5f6b229f200ddc90385d68111e51ac714R63-R68

That's not the same scenario.

(@SomeoneSerge may i please ask you politely to write more detailed responses in your comments in this PR? i often struggle to understand what you actually mean in some of your comments)
