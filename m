From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Sun, 19 Oct 2025 07:32:16 +0000
Message-ID: <439258.rc2442804655@nixpkgs.nixlore.dev>
In-Reply-To: <439258.rc2386040924@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.rc2386040924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2442804655
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
> @@ -0,0 +1,309 @@
> [...]
> +      lib.optionalString
> +        (
> +          lib.meta.availableOn stdenv.hostPlatform numactl
> +          && builtins.any ({ nixPackage, ... }: nixPackage == numactl) debUsed.archSpecificLibraries
> +        )
> +        ''
> +          find . -name package.conf.in \
> +              -exec sed -i "s@FFI_LIB_DIR@FFI_LIB_DIR ${numactl.out}/lib@g" {} \;

Yep, dropped.
