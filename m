From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 18 Sep 2025 14:31:58 +0000
Message-ID: <439258.rc2359623499@nixpkgs.nixlore.dev>
In-Reply-To: <439258.r3240122509@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.r3240122509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2359623499
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-binary.nix b/pkgs/development/compilers/ghc/9.6.6-binary.nix
> @@ -0,0 +1,386 @@
> [...]
> +  runtimeDeps = [
> +    targetPackages.stdenv.cc
> +    targetPackages.stdenv.cc.bintools
> +    coreutils # for cat
> +    (lib.getBin llvmPackages.llvm)
> +  ]
> +  # On darwin, we need unwrapped bintools as well (for otool)
> +  ++ lib.optionals (stdenv.targetPlatform.linker == "cctools") [

Darwin specific code can be removed.
