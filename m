From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: use 16k page size for jemalloc pages
Date: Thu, 07 Aug 2025 13:41:54 +0000
Message-ID: <431493.rc2260379822@nixpkgs.nixlore.dev>
In-Reply-To: <431493.patch.5cada6a2e7e6@nixpkgs.nixlore.dev>
References: <431493@nixpkgs.nixlore.dev> <431493.patch.5cada6a2e7e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431493#discussion_r2260379822
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/difftastic/package.nix b/pkgs/by-name/di/difftastic/package.nix
> @@ -20,7 +20,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-1u3oUbqhwHXD90ld70pjK2XPJe5hpUbJtU78QpIjAE8=";
>  
> -  env = lib.optionalAttrs stdenv.hostPlatform.isStatic { RUSTFLAGS = "-C relocation-model=static"; };
> +  env =
> +    lib.optionalAttrs stdenv.hostPlatform.isStatic { RUSTFLAGS = "-C relocation-model=static"; }
> +    // {
> +      JEMALLOC_SYS_WITH_LG_PAGE = 16;

According to [jemalloc-sys docs](https://crates.io/crates/jemalloc-sys), `JEMALLOC_SYS_WITH_LG_PAGE` specifies the "base 2 log of the allocator page size". Based on the PR title, I assume this should be `2 ** 14 = 16K`.
```suggestion
      # use 2 ** 14 = 16K page size to make this work on some aarch64 systems
      JEMALLOC_SYS_WITH_LG_PAGE = 14;
```
