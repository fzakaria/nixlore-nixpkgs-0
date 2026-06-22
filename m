From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf & patchelf: add options to generate relative RPATHs ($ORIGIN)
Date: Mon, 22 Jun 2026 21:22:58 +0000
Message-ID: <534339.rc3455522525@nixpkgs.nixlore.dev>
In-Reply-To: <534339.patch.4e50dd1ce882@nixpkgs.nixlore.dev>
References: <534339@nixpkgs.nixlore.dev> <534339.patch.4e50dd1ce882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534339#discussion_r3455522525
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -425,6 +425,36 @@ def auto_patchelf_file(logger: Logger, path: Path, runtime_deps: list[Path], app
>              if "$ORIGIN" in existing_rpath:
>                  rpath.append(Path(existing_rpath))
>  
> +    if relative_rpaths:
> +        # Determine the store directory to identify which absolute paths can be made relative.
> +        # Check NIX_STORE environment variable first, then fall back dynamically to libc_lib's grandparent

Do we even need the fallback? `NIX_STORE` is always set in the derivation builder, so that shouldn't really happen unless somebody explicitly unsets it?
