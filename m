From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:09:23 +0000
Message-ID: <440534.rc2326210230@nixpkgs.nixlore.dev>
In-Reply-To: <440534.patch.92c3937bc7ee@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.patch.92c3937bc7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326210230
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
> @@ -26,8 +23,8 @@ let
>      hash = "sha256-7coQegLcgIKiqnonZmgrKlw6FCB3ltSh6oMMvdopeQc=";
>    };
>  
> -  inherit (llvmPackages_15) lld llvm;
> -  inherit (if buildWithPatches then opencl-clang else llvmPackages_15) clang libclang;
> +  inherit (opencl-clang.llvmPkgs) lld llvm;
> +  inherit (opencl-clang) clang libclang;

Does this actually require an LLVM 15 LLD? Since it was never using a patched LLD, I’m guessing it would work with the regular `llvmPackages.lld`. (Unless it’s consuming LLD as a library?)

Similarly, does it actually need a wrapped patched Clang, or just the patched `libclang` and *some* wrapped Clang (or even GCC?) to compile its own code with? I’m not sure we can commit to keeping `wrapCCWith` working for dropped Clangs – we have conditionals in there that can be cleaned up after the drops, although I don’t think any of them would be immediately relevant to the use case here.
