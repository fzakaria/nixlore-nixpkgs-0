From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 18 Sep 2025 14:30:29 +0000
Message-ID: <439258.rc2359616742@nixpkgs.nixlore.dev>
In-Reply-To: <439258.r3240122509@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.r3240122509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2359616742
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-binary.nix b/pkgs/development/compilers/ghc/9.6.6-binary.nix
> @@ -0,0 +1,386 @@
> [...]
> +  coreutils,
> +  targetPackages,
> +
> +  # minimal = true; will remove files that aren't strictly necessary for
> +  # regular builds and GHC bootstrapping.
> +  # This is "useful" for staying within hydra's output limits for at least the
> +  # aarch64-linux architecture.
> +  minimal ? false,

Please remove all code relating to `minimal`, it doesn't really make sense to carry this around as this wouldn't even be built by hydra.nixos.org, so this is just unnecessary maintenance burden.
