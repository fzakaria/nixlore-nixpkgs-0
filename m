From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] various: unpin or bump LLVM
Date: Mon, 18 Aug 2025 14:23:33 +0000
Message-ID: <434642.rc2282567502@nixpkgs.nixlore.dev>
In-Reply-To: <434642.rc2281525943@nixpkgs.nixlore.dev>
References: <434642@nixpkgs.nixlore.dev> <434642.rc2281525943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434642#discussion_r2282567502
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

`llvm-codegen` seems to be broken starting with GHC 9.8, on GHC 9.6 it still works fine. We are not going to remove GHC 9.6 soon. Also a fix for GHC 9.8 - 9.12 is PR'd upstream already: https://github.com/luc-tielen/llvm-codegen/pull/23.

Can we keep it at `llvmPackages_17` until that is removed? Aka we don't need to keep LLVM 17 for that purpose, ofc, but it makes no sense to change it now.
