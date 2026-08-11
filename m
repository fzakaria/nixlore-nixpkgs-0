From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf: add `--relativize-rpath` arg
Date: Tue, 11 Aug 2026 13:23:33 +0000
Message-ID: <551485.rc3758323583@nixpkgs.nixlore.dev>
In-Reply-To: <551485.patch.3bda6b678a76@nixpkgs.nixlore.dev>
References: <551485@nixpkgs.nixlore.dev> <551485.patch.3bda6b678a76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551485#discussion_r3758323583
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -317,7 +346,7 @@ def log(self, event: Event) -> None:
>  
>  
>  
> -def auto_patchelf_file(logger: Logger, path: Path, runtime_deps: list[Path], append_rpaths: list[Path] = [], keep_libc: bool = False, preserve_origin: bool = False, extra_args: list[str] = []) -> list[Dependency]:
> +def auto_patchelf_file(logger: Logger, runtime_deps: list[Path], append_rpaths: list[Path] = [], keep_libc: bool = False, preserve_origin: bool = False, relativize_rpath: bool = False, extra_args: list[str] = [], *, path: Path, containing_path: Path) -> list[Dependency]:

Not too fond of this partial rewrite. At this point, you may as well make it `def auto_patchelf_file(*, ...)`. The arguments are positional out of habit, because there is only one call. But we should pass them all as keywords, in particular those with default values.
