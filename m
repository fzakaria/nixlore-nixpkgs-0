From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Thu, 08 Oct 2026 13:18:45 +0000
Message-ID: <565702.rc4219425632@nixpkgs.nixlore.dev>
In-Reply-To: <565702.patch.297e02573170@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.patch.297e02573170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4219425632
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
> @@ -0,0 +1,277 @@
> [...]
> +        fi
> +    done
> +}
> +
> +get_dimensions() {
> +    local src=$1
> +    local out=$(@tiffinfo@ "$src")
> +    @tiffinfo@ "$src" | @sed@ -nE -e 's/^ *Image Width: ([0-9]+) Image Length: ([0-9]+)$/\1x\2/p'

My clanker complains that TIFF dimensions can be rational, in which case `tiffinfo` prints the result like `72.5`. Then `get_dimensions` returns empty strings, which fails below in `$(( ... / ... ))` Even if we were to pass fractional there, bash `/` doesn't know how to deal with it.

```
>  echo $((1000/75.5))
bash: 1000/75.5: arithmetic syntax error: invalid arithmetic operator (error token is ".5")
```
