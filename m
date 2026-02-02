From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: Fix ignore-missing for dlopen with multiple sonames
Date: Mon, 02 Feb 2026 11:46:52 +0000
Message-ID: <485011.rc2753948429@nixpkgs.nixlore.dev>
In-Reply-To: <485011.patch.9a56f3adf125@nixpkgs.nixlore.dev>
References: <485011@nixpkgs.nixlore.dev> <485011.patch.9a56f3adf125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485011#discussion_r2753948429
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -344,8 +345,8 @@ def auto_patchelf_file(path: Path, runtime_deps: list[Path], append_rpaths: list
>                  break
>  
>          if not was_found:
> -            dep_name = dep[0] if len(dep) == 1 else f"any({', '.join(map(str, dep))})"
> -            dependencies.append(Dependency(path, dep_name, found=False))
> +            dep_name = dep[0].name if len(dep) == 1 else f"any({', '.join(map(str, dep))})"
> +            dependencies.append(Dependency(path, dep_name, dep, found=False))

Alternatively, the dep_name could be filled automagically from inside "Dependency" itself.
Or never filled and generated on-demand when printing it.
