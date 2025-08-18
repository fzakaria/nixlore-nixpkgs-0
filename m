From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] various: unpin or bump LLVM
Date: Mon, 18 Aug 2025 12:38:21 +0000
Message-ID: <434642.rc2282281042@nixpkgs.nixlore.dev>
In-Reply-To: <434642.rc2281525943@nixpkgs.nixlore.dev>
References: <434642@nixpkgs.nixlore.dev> <434642.rc2281525943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434642#discussion_r2282281042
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

I tested it now and this then fails with this:
```
Error: Setup: The program 'llvm-config' version >=15.0.0 && <=17.99.99 is
required but the version found at
/nix/store/9r43znl0msv0nrp2sl8h0wjilncrxr4m-llvm-19.1.7-dev/bin/llvm-config is
version 19.1.7
```
