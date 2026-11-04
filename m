From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf,autoPatchelfHook: sort library walks for determinism
Date: Wed, 04 Nov 2026 03:55:20 +0000
Message-ID: <556272.rc4463394012@nixpkgs.nixlore.dev>
In-Reply-To: <556272.rc3898996351@nixpkgs.nixlore.dev>
References: <556272@nixpkgs.nixlore.dev> <556272.rc3898996351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556272#discussion_r4463394012
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -144,7 +144,10 @@ def osabi_are_compatible(wanted: str, got: str) -> bool:
>  
>  def glob(path: Path, pattern: str, recursive: bool) -> Iterator[Path]:
>      if path.is_dir():
> -        return path.rglob(pattern) if recursive else path.glob(pattern)
> +        # Sort siblings: readdir order is not reproducible.
> +        return iter(sorted(
> +            path.rglob(pattern) if recursive else path.glob(pattern),
> +            key=lambda p: (p.parent.parts, p.name)))

I think so. Plain `sorted()` and `key=p.parts` both put `lib/a/libfoo.so` before `lib/libfoo.so`, and `find_dependency` takes the first compatible match, which would be the subdirectory's copy. The key keeps a directory's own files first.
