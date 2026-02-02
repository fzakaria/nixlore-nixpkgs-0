From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: Include transitive dlopen dependencies for musl
Date: Mon, 02 Feb 2026 14:42:23 +0000
Message-ID: <475746.rc2754687496@nixpkgs.nixlore.dev>
In-Reply-To: <475746.patch.b732cae45613@nixpkgs.nixlore.dev>
References: <475746@nixpkgs.nixlore.dev> <475746.patch.b732cae45613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475746#discussion_r2754687496
X-GitHub-Login: layus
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

I am still confused about this change. Was the old code buggy ?

I think I need a hint about all the `.parent` introduced in this PR
