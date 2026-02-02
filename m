From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: Fix ignore-missing for dlopen with multiple sonames
Date: Mon, 02 Feb 2026 11:45:27 +0000
Message-ID: <485011.rc2753943112@nixpkgs.nixlore.dev>
In-Reply-To: <485011.patch.9a56f3adf125@nixpkgs.nixlore.dev>
References: <485011@nixpkgs.nixlore.dev> <485011.patch.9a56f3adf125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485011#discussion_r2753943112
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -335,7 +336,7 @@ def auto_patchelf_file(path: Path, runtime_deps: list[Path], append_rpaths: list
>              elif found_dependency := find_dependency(candidate.name, file_arch, file_osabi):
>                  origin_rpath_entry = find_first_matching_rpath_with_origin(path, found_dependency, existing_rpaths) if preserve_origin else None
>                  rpath.append(origin_rpath_entry or found_dependency)
> -                dependencies.append(Dependency(path, candidate, found=True))
> +                dependencies.append(Dependency(path, candidate.name, [candidate], found=True))

I feel like the name here should still be `f"any({', '.join(map(str, dep))})"`. I do not think the name is used anywhere programatically anymore from there on, and it feels a bit confusing to me that an "any" dependency resolves to a single library.

I would like to have logging in the form of 
```    found any(libGL.so.1, libOpenGL.so.0) -> /nix/store/hash-opengl/lib/libOpenGL.so.0 ```

Instead of 
```    found libOpenGL.so.0 -> /nix/store/hash-opengl/lib/libOpenGL.so.0 ```

Which hides the real dependency spec.
