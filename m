From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: add --enforce-priority option
Date: Mon, 02 Feb 2026 10:21:15 +0000
Message-ID: <485705.rc2753602800@nixpkgs.nixlore.dev>
In-Reply-To: <485705.patch.376bbe767d50@nixpkgs.nixlore.dev>
References: <485705@nixpkgs.nixlore.dev> <485705.patch.376bbe767d50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485705#discussion_r2753602800
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -50,21 +51,25 @@ def is_separate_debug_object(elf: ELFFile) -> bool:
> [...]
> +                dependencies.append(([Path(tag.needed)], Priority.required))
>              break # There is only one dynamic section
>  
>      return dependencies
>  
> -
> -def get_dlopen_dependencies(elf: ELFFile) -> list[list[Path]]:
> +def get_dlopen_dependencies(elf: ELFFile) -> list[tuple[list[Path], Priority]]:

A newline has been removed here. Could you perform a linter pass on your code (or just re-add the newline ?
