From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: fix static build
Date: Wed, 30 Jul 2025 08:47:36 +0000
Message-ID: <425678.rc2241959823@nixpkgs.nixlore.dev>
In-Reply-To: <425678.patch.784e64c7c0c8@nixpkgs.nixlore.dev>
References: <425678@nixpkgs.nixlore.dev> <425678.patch.784e64c7c0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425678#discussion_r2241959823
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e2/e2fsprogs/package.nix b/pkgs/by-name/e2/e2fsprogs/package.nix
> @@ -81,6 +81,9 @@ stdenv.mkDerivation rec {
>        "--disable-e2initrd-helper"
>      ];
>  
> +  NIX_LDFLAGS =
> +    if stdenv.hostPlatform.isStatic then "-lz -lbz2 -llzma -lcrypto -lxml2 -lzstd" else null;

This shouldn't be necessary. Transitive dependencies like these should be picked up from pkg-config. If this is fixing things, it means that either e2fsprogs isn't using pkg-config where it should be, is using it incorrectly, or the .pc files for dependencies are wrong.  Whichever of these it is, the underlying issue should be fixed rather than hacking around it like this.
