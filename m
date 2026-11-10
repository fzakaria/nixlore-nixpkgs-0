From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart_0_15: fix build with system jemalloc
Date: Tue, 10 Nov 2026 23:12:17 +0000
Message-ID: <586026.rc4531737527@nixpkgs.nixlore.dev>
In-Reply-To: <586026.patch.6828b76e69a7@nixpkgs.nixlore.dev>
References: <586026@nixpkgs.nixlore.dev> <586026.patch.6828b76e69a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586026#discussion_r4531737527
X-GitHub-Login: NickCao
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

rust-jemalloc-sys-unprefixed works for stalwart 1.0, can we try the same?
