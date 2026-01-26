From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] auto-patchelf: add --structured-logs feature, add test
Date: Mon, 26 Jan 2026 08:13:34 +0000
Message-ID: <483740.rc2726678738@nixpkgs.nixlore.dev>
In-Reply-To: <483740.patch.c45f0081875e@nixpkgs.nixlore.dev>
References: <483740@nixpkgs.nixlore.dev> <483740.patch.c45f0081875e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483740#discussion_r2726678738
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -233,40 +233,93 @@ def find_first_matching_rpath_with_origin(binary: Path, lib_dir: Path, rpaths: l
> [...]
> +        """Output an event immediately. In structured mode, output JSON. In human-readable mode, output human-readable text."""
> +        if self.structured:
> +            event_type = type(event).__name__
> +            event_data = asdict(event)
> +            print(json.dumps({event_type: event_data}, default=str))
> +        else:
> +            print(event.to_human_readable_str())
> +

I would add an `trace()` function (or `debug`, or `info`, up to you) method here to replace all the 

```
    if not logger.structured:
        print(f"searching for dependencies of {path}")
```

with 

```
    logger.trace(f"searching for dependencies of {path}")
```

This avoids sprinkling `if not logger.structured:` everywhere.
