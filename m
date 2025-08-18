From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] various: unpin or bump LLVM
Date: Mon, 18 Aug 2025 14:53:14 +0000
Message-ID: <434642.rc2282646418@nixpkgs.nixlore.dev>
In-Reply-To: <434642.rc2281525943@nixpkgs.nixlore.dev>
References: <434642@nixpkgs.nixlore.dev> <434642.rc2281525943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434642#discussion_r2282646418
X-GitHub-Login: emilazy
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

LLVM 17 is already deleted in my local tree. The fact that it has been broken since 25.05 and nobody has unmarked it broken implies to me that nobody cares about it, and the PR you linked has been idle for half a year. I’d rather not put work into it. If you’d like, I can move this to the part of the stack where I drop the LLVM version and just drop the override entirely.
