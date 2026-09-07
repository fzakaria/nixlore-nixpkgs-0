From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf & patchelf: add options to generate relative RPATHs ($ORIGIN)
Date: Mon, 07 Sep 2026 10:49:21 +0000
Message-ID: <534339.rc3948974437@nixpkgs.nixlore.dev>
In-Reply-To: <534339.patch.4e50dd1ce882@nixpkgs.nixlore.dev>
References: <534339@nixpkgs.nixlore.dev> <534339.patch.4e50dd1ce882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534339#discussion_r3948974437
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -425,6 +425,33 @@ def auto_patchelf_file(logger: Logger, path: Path, runtime_deps: list[Path], app
> [...]
> +
> +        relative_rpath = []
> +        for r in rpath:
> +            if not r.is_absolute():
> +                relative_rpath.append(r)
> +            else:
> +                in_store = True
> +                if store_path:

suggestion: This if seems  not needed cause store_path must be set by the assert above.
