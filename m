From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Tue, 30 Jun 2026 20:56:40 +0000
Message-ID: <537167.rc3501798347@nixpkgs.nixlore.dev>
In-Reply-To: <537167.rc3501691301@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev> <537167.rc3501691301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3501798347
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
> @@ -1,38 +1,85 @@
> [...]
> +            "tempdir '%s' exceeds %s bytes limit, defaulting to %s instead",
> +            tmpdir,
> +            MAX_TMPDIR_LENGTH,
> +            short_tmpdir,
>          )
>  
> -        return TemporaryDirectory(prefix="nixos-rebuild.", dir="/tmp")
> +        tmpdir.cleanup()

At minimum I think we need to refactor this code, something like:

```python
    prefix = "nixos-rebuild."
    tmpdir = TemporaryDirectory(prefix=prefix)
    if len(tmpdir.name) > MAX_TMPDIR_LENGTH:
       logger.debug(...)
       # let's avoid reassigning tmpdir here
       tmpdir.cleanup()
       # I can't see a good reason to log the new temporary directory in log, so this is fine
       return TemporaryDirectory(prefix=prefix, dir="/tmp")
    return tmpdir
```

The explicitly cleanup is not needed as long as we free the original `tmpdir`, but we may want to keep it just to be sure.

I still don't like that we are creating 2 separate temporary directories though, but to be honest I can't see any big issues.
