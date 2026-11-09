From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: fix build with forced system libraries
Date: Mon, 09 Nov 2026 02:45:18 +0000
Message-ID: <585169.rc4509012099@nixpkgs.nixlore.dev>
In-Reply-To: <585169.patch.68308e1a9d96@nixpkgs.nixlore.dev>
References: <585169@nixpkgs.nixlore.dev> <585169.patch.68308e1a9d96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585169#discussion_r4509012099
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
> @@ -120,13 +122,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
>    env = {
>      ZSTD_SYS_USE_PKG_CONFIG = true;
>      ROCKSDB_INCLUDE_DIR = "${rocksdb'}/include";
>      ROCKSDB_LIB_DIR = "${rocksdb'}/lib";
> +  }
> +  // lib.optionalAttrs enableJemalloc {
> +    JEMALLOC_OVERRIDE = "${jemalloc}/lib/libjemalloc.so";

You shouldn't do this manually, we have `rust-jemalloc-sys` that sets up jemalloc properly with prefixes
