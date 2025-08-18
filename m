From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] various: unpin or bump LLVM
Date: Mon, 18 Aug 2025 07:26:58 +0000
Message-ID: <434642.rc2281525943@nixpkgs.nixlore.dev>
In-Reply-To: <434642.patch.8fb6d06f7a7c@nixpkgs.nixlore.dev>
References: <434642@nixpkgs.nixlore.dev> <434642.patch.8fb6d06f7a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434642#discussion_r2281525943
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -184,7 +184,7 @@ builtins.intersectAttrs super {
>  
>    # Doesn't declare LLVM dependency, needs llvm-config
>    llvm-codegen = addBuildTools [
> -    pkgs.llvmPackages_17.llvm.dev # for native llvm-config
> +    pkgs.llvmPackages.llvm.dev # for native llvm-config

`haskellPackages.llvm-codegen` builds as `NIXPKGS_ALLOW_BROKEN=1 nix-build -A haskell.packages.ghc94.llvm-codegen` for me on master, so we can test that way (didn't do, yet)
