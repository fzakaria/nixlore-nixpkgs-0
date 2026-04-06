From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Mon, 06 Apr 2026 20:30:11 +0000
Message-ID: <500971.rc3041531160@nixpkgs.nixlore.dev>
In-Reply-To: <500971@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3041531160
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/nix_required_mounts.py
> @@ -0,0 +1,321 @@
> [...]
> +        out.append(p)
> +
> +    return out
> +
> +
> +def discover_reachable_paths(
> +    inputs: Iterable[PathString], follow_symlinks: bool
> +) -> list[PathString]:

OK, after one more glance, this at least needs to be renamed into something like `symlink_targets_deep` in order to be factual. For example, consider

```python
        {
            "a": "file",
            "b/1": "file",
            "b/2": "-> ../a",
            "c": "-> b",
        }
```

and `discover...([root / "c"], follow_...=True)`. In any common sense of the word "reachable", "b/1" is one, but it's not output by the function nor do we want it in the outputs.
