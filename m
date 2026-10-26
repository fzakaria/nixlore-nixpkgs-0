From: "STRUCTiX" <STRUCTiX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhabit: fix missing libicui18n.so from native_natural_sort
Date: Mon, 26 Oct 2026 18:31:31 +0000
Message-ID: <558471.rc4381006229@nixpkgs.nixlore.dev>
In-Reply-To: <558471.patch.1e86aea18462@nixpkgs.nixlore.dev>
References: <558471@nixpkgs.nixlore.dev> <558471.patch.1e86aea18462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558471#discussion_r4381006229
X-GitHub-Login: STRUCTiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/native_natural_sort/default.nix b/pkgs/development/compilers/dart/package-source-builders/native_natural_sort/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  setupHook = writeScript "${finalAttrs.pname}-setup-hook" ''
> +    nativeNaturalSortIcuHook() {
> +      runtimeDependencies+=('${lib.getLib icu}')
> +    }
> +
> +    preFixupHooks+=(nativeNaturalSortIcuHook)
> +  '';

This part is not needed as the ICU store path is in libapp.so, so ICU is already kept in the closure.
