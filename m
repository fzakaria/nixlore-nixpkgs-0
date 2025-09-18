From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 18 Sep 2025 15:13:24 +0000
Message-ID: <439258.rc2359824575@nixpkgs.nixlore.dev>
In-Reply-To: <439258.rc2359622623@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.rc2359622623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2359824575
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-binary.nix b/pkgs/development/compilers/ghc/9.6.6-binary.nix
> @@ -0,0 +1,386 @@
> [...]
> +
> +  libEnvVar = lib.optionalString stdenv.hostPlatform.isDarwin "DY" + "LD_LIBRARY_PATH";
> +
> +  runtimeDeps = [
> +    targetPackages.stdenv.cc
> +    targetPackages.stdenv.cc.bintools
> +    coreutils # for cat
> +    (lib.getBin llvmPackages.llvm)

loongarch64 needs LLVM, POWER shouldn't. Just remove `llvmPackages` from the dependencies altogether. If the `installCheckPhase` and bootstrapping GHC succeed without LLVM available in the derivation, then NCG works (which I would expect). GHC should already be using it by default.

You can leave the edits to `settings` since the LLVM backend is also available optionally if the user passes `-fllvm`.
