From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-next] apache-orc: 2.2.1 -> 2.3.0, fix build with protobuf 34
Date: Fri, 13 Mar 2026 16:01:45 +0000
Message-ID: <499475.rc2932203995@nixpkgs.nixlore.dev>
In-Reply-To: <499475.rc2932021145@nixpkgs.nixlore.dev>
References: <499475@nixpkgs.nixlore.dev> <499475.rc2932021145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499475#discussion_r2932203995
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-orc/package.nix b/pkgs/by-name/ap/apache-orc/package.nix
> @@ -69,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ORC_FORMAT_URL = orc-format;
>      PROTOBUF_HOME = protobuf;
>      SNAPPY_ROOT = snappy.dev;
> -    ZLIB_ROOT = zlib.dev;
> +    ZLIB_HOME = zlib.dev;
>      ZSTD_ROOT = zstd.dev;

I've updated all of them from `_ROOT` to `_HOME`, as that seems to be what upstream prefers:

https://github.com/apache/orc/blob/dff5e92d304c83557f0ee92c578c9d55c04c6e0e/cmake_modules/ThirdpartyToolchain.cmake#L55-L77

I did have to add `SNAPPY_HOME` to arrow-cpp accordingly, but I think that makes sense to do.
