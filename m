From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Thu, 19 Mar 2026 09:54:22 +0000
Message-ID: <500971.rc2958950190@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc2956736913@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc2956736913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2958950190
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

That is a very good additional test case that unearths something that we don't handle at all right now.

currently we would simply return `["/baz"]`.

I do realize that we should return `["/foo", "/bar", "/baz"]`.

As this PR fixes a lot of problems that are different to this one, i suggest building that as a followup. What do you think?
