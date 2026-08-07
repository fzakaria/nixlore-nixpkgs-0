From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust_1_97: build against LLVM 22
Date: Fri, 07 Aug 2026 09:58:12 +0000
Message-ID: <544495.rc3734957533@nixpkgs.nixlore.dev>
In-Reply-To: <544495.patch.051c479d9ace@nixpkgs.nixlore.dev>
References: <544495@nixpkgs.nixlore.dev> <544495.patch.051c479d9ace@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544495#discussion_r3734957533
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4061,7 +4061,9 @@ with pkgs;
>    wrapRustcWith = { rustc-unwrapped, ... }@args: callPackage ../build-support/rust/rustc-wrapper args;
>    wrapRustc = rustc-unwrapped: wrapRustcWith { inherit rustc-unwrapped; };
>  
> -  rust_1_97 = callPackage ../development/compilers/rust/1_97.nix { };
> +  rust_1_97 = callPackage ../development/compilers/rust/1_97.nix {
> +    llvm_22 = llvmPackages_22.libllvm;
> +  };

Why is this change necessary?  This looks like it ought to follow automatically from the `callPackage` behaviour. If it doesn't, I'd suggest removing the `llvm_22` argument entirely and just referencing `llvmPackages_22.libllvm` within the package definition. If neither of these are appropriate, a comment explaining what the override achieves is.
