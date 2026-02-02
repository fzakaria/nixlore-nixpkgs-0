From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: Include transitive dlopen dependencies for musl
Date: Mon, 02 Feb 2026 15:21:37 +0000
Message-ID: <475746.rc2754889608@nixpkgs.nixlore.dev>
In-Reply-To: <475746.rc2754667213@nixpkgs.nixlore.dev>
References: <475746@nixpkgs.nixlore.dev> <475746.rc2754667213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475746#discussion_r2754889608
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -343,6 +345,16 @@ def auto_patchelf_file(path: Path, runtime_deps: list[Path], append_rpaths: list
> [...]
>                  break
>  
> +        # dlopen() on musl libc searches only the executable's rpath, so its
> +        # dependency set must include all transitively dlopened dependencies
> +        if file_is_dynamic_executable and found_dependency:
> +            try:
> +                with open_elf(found_dependency) as elf:
> +                    file_dependencies += get_dlopen_dependencies(elf)

If we do a special case, it should be a special case for Glibc, not a special case for musl.  For other libc implementations where we don't know the behaviour, it's preferable to do the right thing non-optimally (if libc works like Glibc) than it is to produce incorrect results (if libc works like musl).
