From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:26:46 +0000
Message-ID: <440534.rc2326226541@nixpkgs.nixlore.dev>
In-Reply-To: <440534.r3191022053@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.r3191022053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326226541
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/llvm/default.nix b/pkgs/by-name/op/opencl-clang/llvm/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +            (p: (!lib.hasInfix "-polly" p))
> +            tools.libllvm.patches;
> +        clangPatches =
> +          # Would take tools.libclang.patches, but this introduces a cycle due
> +          # to replacements depending on the llvm outpath (e.g. the LLVMgold patch).
> +          # So take the only patch known to be necessary.
> +          ./clang/gnu-install-dirs.patch;
> +      };

Unnecessary, as mentioned elsewhere (though the whole package scope is, really).
