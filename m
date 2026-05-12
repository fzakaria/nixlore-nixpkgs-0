From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: catch OSError for compressed ELF parsing failures
Date: Tue, 12 May 2026 15:12:15 +0000
Message-ID: <519339.rc3227574591@nixpkgs.nixlore.dev>
In-Reply-To: <519339.patch.e83721726332@nixpkgs.nixlore.dev>
References: <519339@nixpkgs.nixlore.dev> <519339.patch.e83721726332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519339#discussion_r3227574591
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -192,7 +192,7 @@ def populate_cache(initial: list[Path], recursive: bool =False) -> None:
>                      lib_dirs += rpath
>                      soname_cache[(path.name, arch)].append((resolved.parent, osabi))
>  
> -            except ELFError:
> +            except (ELFError, OSError):

You shouldn't catch all `OSError`s here. Only the one with `errno.EINVAL` (which doesn't have a specific subclass). https://docs.python.org/3/library/errno.html#errno.EINVAL
