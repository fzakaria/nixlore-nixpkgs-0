From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libultrahdr: Restrict meta.platforms, imagemagick: Enable libultrahdr only when it's available
Date: Wed, 03 Jun 2026 23:45:55 +0000
Message-ID: <527782.rc3352565646@nixpkgs.nixlore.dev>
In-Reply-To: <527782.patch.5ea2b5dcf733@nixpkgs.nixlore.dev>
References: <527782@nixpkgs.nixlore.dev> <527782.patch.5ea2b5dcf733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527782#discussion_r3352565646
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libultrahdr/package.nix b/pkgs/by-name/li/libultrahdr/package.nix
> @@ -102,7 +102,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          "armv7l"
> +          "riscv64"
> +          "riscv32"
> +          "loongarch64"
> +        ];
> +      in
> +      lib.lists.intersectLists lib.platforms.all (
> +        builtins.concatLists (map (os: (map (arch: "${arch}-${os}") archs)) oss)

Nit: this is what `lib.mapCartesianProduct` is for.
