From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf,autoPatchelfHook: sort library walks for determinism
Date: Mon, 31 Aug 2026 22:30:57 +0000
Message-ID: <556272.rc3898996351@nixpkgs.nixlore.dev>
In-Reply-To: <556272.patch.3c25e69ca86c@nixpkgs.nixlore.dev>
References: <556272@nixpkgs.nixlore.dev> <556272.patch.3c25e69ca86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556272#discussion_r3898996351
X-GitHub-Login: layus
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

Do we even need a key here ?
Why not simply p, or p.parts ?
Maybe add a comment if this is really needed.
