From: "oynqr" <oynqr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart_0_15: fix build with system jemalloc
Date: Wed, 11 Nov 2026 10:48:34 +0000
Message-ID: <586026.rc4536945513@nixpkgs.nixlore.dev>
In-Reply-To: <586026.rc4531737527@nixpkgs.nixlore.dev>
References: <586026@nixpkgs.nixlore.dev> <586026.rc4531737527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586026#discussion_r4536945513
X-GitHub-Login: oynqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_15/package.nix b/pkgs/by-name/st/stalwart_0_15/package.nix
> @@ -13,12 +13,20 @@
> [...]
>    stalwartEnterprise ? false,
>    buildPackages,
>  }:
>  
> +let
> +  # jemalloc's operator new/delete are exported unprefixed and get picked up by
> +  # RocksDB, which then segfaults calling glibc's malloc_usable_size on them.
> +  rust-jemalloc-sys' = rust-jemalloc-sys.overrideAttrs (oldAttrs: {

That worked. Thank you!
