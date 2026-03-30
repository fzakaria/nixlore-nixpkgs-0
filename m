From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Mon, 30 Mar 2026 08:27:04 +0000
Message-ID: <500971.rc3008301841@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc3007256660@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc3007256660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3008301841
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix-required-mounts/nix_required_mounts.py
> @@ -0,0 +1,325 @@
> [...]
> +        if p in out:
> +            break
> +        out.append(p)
> +
> +    return out
> +
> +
> +def symlink_closure(path: Path) -> list[Path]:

Like in the example:

```python
{
   "foo": "dir",
   "bar": "dir",
   "baz": "dir",
   "a": "-> foo",
   "foo/b": "-> ../bar",
   "bar/c": "-> ../baz",
}
```

It is not sufficient to contain the folder `/a/b/c` in the sandbox because `/a/b/c` is actually `/baz` and the link that links to `/baz`/ is actually in `/bar` and hence that also needs to be part of the sandbox. so to even access anything in `/a/b/c/` (which is `/baz`), `/foo`/, `/bar`, also need to be available in the sandbox because they contain the other symlinks.

This may not be needed when you use the sandbox mapping `/a/b/c=/a/b/c`, but when you say `/a=/a`, then we need all these symlinks for the sandbox to be able to access `/a/b/c`. Especially when using AMD hardware there is some nasty symlink nesting in `/dev/` and `/sys/` going on.
