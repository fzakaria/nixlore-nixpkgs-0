From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Wed, 18 Mar 2026 23:07:46 +0000
Message-ID: <500971.rc2956736913@nixpkgs.nixlore.dev>
In-Reply-To: <500971.r3971356883@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.r3971356883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2956736913
X-GitHub-Login: ConnorBaker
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

To clarify, do this function collect both the location of each symlink as well as its target?

That is, if we have

```
- /
  - foo
    - b -> /bar
  - bar
    - c -> /baz
  - baz
  - a -> /foo
```

what would we expect `/a/b/c` to return?
