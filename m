From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: Include transitive dlopen dependencies for musl
Date: Mon, 02 Feb 2026 14:38:25 +0000
Message-ID: <475746.rc2754667213@nixpkgs.nixlore.dev>
In-Reply-To: <475746.patch.b732cae45613@nixpkgs.nixlore.dev>
References: <475746@nixpkgs.nixlore.dev> <475746.patch.b732cae45613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475746#discussion_r2754667213
X-GitHub-Login: layus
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

If we start doing a BFS on the dlopen dependencies, then this requires caching, or bare minimum a set of already explored names. In case of a dependency loop, this could iterate forever.

I would also ensure that this logic is not applied to non-musl binaries. Adding entries to the RPATH is indeed not a problem for finding the right library, but the lookups are searching the rpath linearly. Adding the same RPATH entry multiple times hurts startup performance quite a lot.
