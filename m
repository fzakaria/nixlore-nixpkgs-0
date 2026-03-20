From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Fri, 20 Mar 2026 22:06:19 +0000
Message-ID: <500971.rc2968169775@nixpkgs.nixlore.dev>
In-Reply-To: <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2968169775
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -100,6 +230,188 @@ def validate_mounts(pattern: Pattern) -> List[Tuple[PathString, PathString, bool
> [...]
> +    ...     paths = [(tt.subst(x), tt.subst(y)) for x, y in paths]
> +    ...     paths_far_up = paths
> +    >>> print(pformat(paths_chain_jump))
> +    [('/guest/chain/a', '${TMP}/chain/a'),
> +     ('/guest/chain/b', '${TMP}/chain/b'),
> +     ('/guest/chain/c', '${TMP}/chain/c'),
> +     ('/guest/jump/a', '${TMP}/jump/a'),
> +     ('/guest/jump/c/d', '${TMP}/jump/c/d')]

```diff
Differences (unified diff with -expected +actual):
    @@ -1,5 +1,5 @@
    -[('/guest/chain/a', '${TMP}/chain/a'),
    - ('/guest/chain/b', '${TMP}/chain/b'),
    +[('${TMP}/chain/a', '${TMP}/chain/a'),
    + ('${TMP}/chain/b', '${TMP}/chain/b'),
    + ('${TMP}/jump/c/d', '${TMP}/jump/c/d'),
      ('/guest/chain/c', '${TMP}/chain/c'),
    - ('/guest/jump/a', '${TMP}/jump/a'),
    - ('/guest/jump/c/d', '${TMP}/jump/c/d')]
    + ('/guest/jump/a', '${TMP}/jump/a')]
```
