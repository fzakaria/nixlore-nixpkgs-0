From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: Fix ignore-missing for dlopen with multiple sonames
Date: Tue, 03 Feb 2026 07:56:07 +0000
Message-ID: <485011.rc2757709773@nixpkgs.nixlore.dev>
In-Reply-To: <485011.rc2753948429@nixpkgs.nixlore.dev>
References: <485011@nixpkgs.nixlore.dev> <485011.rc2753948429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485011#discussion_r2757709773
X-GitHub-Login: LRFLEW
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

That makes sense. I figure it's better to limit the number of variables storing potentially redundant data, so I changed `name` and `found` into functions that evaluates their values using `candidates` and `location` respectively,
