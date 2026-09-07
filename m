From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf & patchelf: add options to generate relative RPATHs ($ORIGIN)
Date: Mon, 07 Sep 2026 10:51:14 +0000
Message-ID: <534339.rc3948990755@nixpkgs.nixlore.dev>
In-Reply-To: <534339.patch.4e50dd1ce882@nixpkgs.nixlore.dev>
References: <534339@nixpkgs.nixlore.dev> <534339.patch.4e50dd1ce882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534339#discussion_r3948990755
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/setup-hook.sh b/pkgs/development/tools/misc/patchelf/setup-hook.sh
> @@ -16,5 +16,39 @@ patchELF() {
>          if ! isELF "$i"; then continue; fi
>          echo "shrinking $i"
>          patchelf --shrink-rpath "$i" || true
> +
> +        if [[ -n "${patchelfRelativeRpaths-}" ]]; then
> +            local rpath
> +            if rpath=$(patchelf --print-rpath "$i") && [ -n "$rpath" ]; then
> +                local store_path="${NIX_STORE:-/nix/store}"

suggestion: should that default be aligned in the python script as well?
