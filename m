From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:45:57 +0000
Message-ID: <440534.rc2326275539@nixpkgs.nixlore.dev>
In-Reply-To: <440534.patch.92c3937bc7ee@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.patch.92c3937bc7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326275539
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/package.nix b/pkgs/by-name/op/opencl-clang/package.nix
> @@ -2,58 +2,74 @@
> [...]
>  
>    passthru = rec {
> +    inherit
> +      llvmPkgs
> +      llvm
> +      libclang
> +      patchesOut
> +      ;

Since you said `opencl-clang` is only used for `intel-graphics-compiler`, maybe it should be inlined into that package, too? I think it’s best to avoid exposing this single‐purpose LLVM build accessibly outside of `passthru.tests`, and the two derivations seem quite coupled, from what you’ve said.

But as I said in the initial comment, it’s likely you don’t even need a separate package here…
