From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf: add `--relativize-rpath` arg
Date: Tue, 11 Aug 2026 13:53:38 +0000
Message-ID: <551485.rc3758557154@nixpkgs.nixlore.dev>
In-Reply-To: <551485.rc3758323583@nixpkgs.nixlore.dev>
References: <551485@nixpkgs.nixlore.dev> <551485.rc3758323583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551485#discussion_r3758557154
X-GitHub-Login: flokli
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

Updated the function to require passing everything as keywords.

Put one argument per line, as it's quite a lot of them and there's prior art of it in the `auto_patchelf` function (which doesn't fully require everything as keywords yet, but I didn't want to refactor-creep too much :laughing: )
