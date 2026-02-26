From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_opencilk: init at 19.1.7 (OpenCilk v3.0)
Date: Thu, 26 Feb 2026 02:57:07 +0000
Message-ID: <494221.rc2856620493@nixpkgs.nixlore.dev>
In-Reply-To: <494221.patch.d85a2a88ef17@nixpkgs.nixlore.dev>
References: <494221@nixpkgs.nixlore.dev> <494221.patch.d85a2a88ef17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494221#discussion_r2856620493
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -158,6 +159,29 @@ makeScopeWithSplicing' {
> [...]
> +          ln -sf ${targetLlvmPackages.cheetah}/lib/*.* "$rsrc/lib/" 2>/dev/null || true
> +
> +          # Merge cheetah cilk headers into clang resource include directory
> +          rm "$rsrc/include"
> +          mkdir -p "$rsrc/include"
> +          ln -s ${lib.getLib cc}/lib/clang/${clangVersion}/include/* "$rsrc/include/"
> +          cp -rs ${targetLlvmPackages.cheetah}/include/* "$rsrc/include/"
>          '';

The OpenCilk-specific `rm "$rsrc/include"` will fail on FreeBSD: in `mkExtraBuildCommands0` FreeBSD uses `-idirafter .../include` and does not create `$rsrc/include` at all, so `rm` returns non-zero and aborts the wrapper build.

Make the removal conditional on `!stdenv.targetPlatform.isFreeBSD` and/or use `rm -f` (and only rebuild `$rsrc/include` when it exists / is a symlink).
```suggestion
        + lib.optionalString isOpenCilk (
          if stdenv.targetPlatform.isFreeBSD then ''
            # On FreeBSD, clang does not use -resource-dir for standard headers, so
            # mkExtraBuildCommands0 does not create "$rsrc/include". Skip rebuilding
            # the resource include directory to avoid failing on a missing path.
            :
          '' else ''
            # Merge cheetah runtime and headers into resource root for -fopencilk support
            rm -f "$rsrc/lib"
            mkdir -p "$rsrc/lib"
            for d in ${targetLlvmPackages.compiler-rt.out}/lib/*/; do
              subdir=$(basename "$d")
              mkdir -p "$rsrc/lib/$subdir"
              ln -s "$d"* "$rsrc/lib/$subdir/"
            done
            ln -sf ${targetLlvmPackages.compiler-rt.out}/lib/*.* "$rsrc/lib/" 2>/dev/null || true
            for d in ${targetLlvmPackages.cheetah}/lib/*/; do
              subdir=$(basename "$d")
              mkdir -p "$rsrc/lib/$subdir"
              ln -s "$d"* "$rsrc/lib/$subdir/"
            done
            ln -sf ${targetLlvmPackages.cheetah}/lib/*.* "$rsrc/lib/" 2>/dev/null || true

            # Merge cheetah cilk headers into clang resource include directory
            rm -f "$rsrc/include"
            mkdir -p "$rsrc/include"
            ln -s ${lib.getLib cc}/lib/clang/${clangVersion}/include/* "$rsrc/include/"
            cp -rs ${targetLlvmPackages.cheetah}/include/* "$rsrc/include/"
          ''
        );
```
