From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf & patchelf: add options to generate relative RPATHs ($ORIGIN)
Date: Mon, 22 Jun 2026 18:40:17 +0000
Message-ID: <534339.rc3454642554@nixpkgs.nixlore.dev>
In-Reply-To: <534339.patch.4e50dd1ce882@nixpkgs.nixlore.dev>
References: <534339@nixpkgs.nixlore.dev> <534339.patch.4e50dd1ce882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534339#discussion_r3454642554
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -425,6 +425,36 @@ def auto_patchelf_file(logger: Logger, path: Path, runtime_deps: list[Path], app
> [...]
>                  rpath.append(Path(existing_rpath))
>  
> +    if relative_rpaths:
> +        # Determine the store directory to identify which absolute paths can be made relative.
> +        # Check NIX_STORE environment variable first, then fall back dynamically to libc_lib's grandparent
> +        # (which is guaranteed to point to the store when main() is running successfully).
> +        store_dir_env = os.environ.get('NIX_STORE')
> +        store_path = Path(store_dir_env) if store_dir_env else libc_lib.parent.parent

I think we could also just do libc_lib.parent.parent; I just felt maybe this is easier to test.
