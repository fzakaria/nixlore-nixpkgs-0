From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust_1_97: build against LLVM 22
Date: Fri, 07 Aug 2026 09:55:39 +0000
Message-ID: <544495.rc3734943547@nixpkgs.nixlore.dev>
In-Reply-To: <544495.patch.051c479d9ace@nixpkgs.nixlore.dev>
References: <544495@nixpkgs.nixlore.dev> <544495.patch.051c479d9ace@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544495#discussion_r3734943547
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_97.nix b/pkgs/development/compilers/rust/1_97.nix
> @@ -25,25 +25,34 @@
> [...]
> +  # lowers to AVX512-VNNI intrinsics (e.g. llvm.x86.avx512.vpdpwssd.512)
> +  # that LLVM 21 fails to instruction-select on baseline x86-64
> +  # ("Cannot select"); LLVM 22 lowers them correctly.
> +  # Drop this pin once the default llvmPackages reaches 22.
>    llvmSharedFor =
>      pkgSet:
> -    pkgSet.llvmPackages.libllvm.override (
> +    pkgSet.llvmPackages_22.libllvm.override (

Rather than make these rewrites throughout the file, I'd suggest just setting `llvmPackages = llvmPackages_22` and `llvm = llvm22` in the `let` block.
