From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: Include transitive dlopen dependencies for musl
Date: Mon, 02 Feb 2026 15:12:25 +0000
Message-ID: <475746.rc2754844840@nixpkgs.nixlore.dev>
In-Reply-To: <475746.rc2754687496@nixpkgs.nixlore.dev>
References: <475746@nixpkgs.nixlore.dev> <475746.rc2754687496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475746#discussion_r2754844840
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -327,14 +328,15 @@ def auto_patchelf_file(path: Path, runtime_deps: list[Path], append_rpaths: list
> [...]
>              elif is_libc and not keep_libc:
>                  was_found = True
>                  break
>              elif found_dependency := find_dependency(candidate.name, file_arch, file_osabi):
> -                origin_rpath_entry = find_first_matching_rpath_with_origin(path, found_dependency, existing_rpaths) if preserve_origin else None
> -                rpath.append(origin_rpath_entry or found_dependency)
> +                origin_rpath_entry = find_first_matching_rpath_with_origin(path, found_dependency.parent, existing_rpaths) if preserve_origin else None
> +                rpath.append(origin_rpath_entry or found_dependency.parent)

No, the old code only needed the directory containing the `.so` to add to RPATH. But the new code now needs the full file path to pass to `get_dlopen_dependencies()`. So I changed the cache to store the file path instead of the directory path. The other option would be to do something like `found_dependency_file = found_dependency / candidate.name` here and use that below.
