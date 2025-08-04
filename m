From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Mon, 04 Aug 2025 07:33:18 +0000
Message-ID: <428306.rc2250651364@nixpkgs.nixlore.dev>
In-Reply-To: <428306.rc2249871820@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev> <428306.rc2249871820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#discussion_r2250651364
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  buildInputs = [
> +    libffi
> +    libxml2
> +    libllvm
> +    libclang
> +    mlir
> +  ];
> +  CXXFLAGS = "-Wno-stringop-overflow";

> If you're getting stringop overflow warnings, we should backport a patch to fix them, or send one if it hasn't been done yet.


> 
> real.cpp.o -MF lib/Evaluate/CMakeFiles/FortranEvaluate.dir/fold-real.cpp.o.d -o lib/Evaluate/CMakeFiles/FortranEvaluate.dir/fold-real.cpp.o -c /build/flang-src-20.1.6/flang/lib/Evaluate/fold-real.cpp
>        > virtual memory exhausted: Cannot allocate memory
>        > [173/427] Building CXX object lib/Optimizer/Builder/CMakeFiles/FIRBuilder.dira/Runtime/Intrinsics.cpp.o
>        > [174/427] Building CXX object lib/Evaluate/CMakeFiles/FortranEvaluate.dir/fold-logical.cpp.o
>        > [175/427] Building CXX object lib/Optimizer/CodeGen/CMakeFiles/FIRCodeGen.dir/CodeGen.cpp.o
>        > [176/427] Building CXX object lib/Evaluate/CMakeFiles/FortranEvaluate.dir/tools.cpp.o
>        > ninja: build stopped: subcommand failed.
>        For full logs, run:
>          nix log /nix/store/kw80la80c4dm4din2wfc5pg4grw9qdhp-flang-20.1.6.drv

Do you have a clue about maxmium ofborg memory available?
