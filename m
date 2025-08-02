From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: fix build on 32-bit systems with 64-bit inodes
Date: Sat, 02 Aug 2025 15:33:10 +0000
Message-ID: <430291.rc2249286229@nixpkgs.nixlore.dev>
In-Reply-To: <430291.rc2249162537@nixpkgs.nixlore.dev>
References: <430291@nixpkgs.nixlore.dev> <430291.rc2249162537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430291#discussion_r2249286229
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -90,12 +92,24 @@ let
> [...]
> +        #     HOST_LFS_CFLAGS := $(shell getconf LFS_CFLAGS 2>/dev/null)
> +        #
> +        # `getconf` is not available in early bootstrap and thus the
> +        # build fails on filesystems with 64-bit inodes as:
> +        #     linux-headers> fixdep: error fstat'ing file: scripts/basic/.fixdep.d: Value too large for defined data type
> +        #
> +        # Let's hardcode the output of `getconf` for this case.
> +        "HOST_LFS_CFLAGS=-D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64"

Yeah, `-D_FILE_OFFSET_BITS=64` is enough. I dropped bits related to `structuredAttrs` as it does not need whitespace handling any more.
