From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Thu, 23 Oct 2025 14:12:47 +0000
Message-ID: <445668.rc2455293943@nixpkgs.nixlore.dev>
In-Reply-To: <445668.patch.62d59194b85e@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.patch.62d59194b85e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2455293943
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -59,19 +60,19 @@ let
> [...]
>                version
>                patchesFn
> +              bootBintools
> +              bootBintoolsNoLibc
>                ;
> +
> +            buildLlvmPackages = buildPackages."llvmPackages_${attrName}";
> +            targetLlvmPackages = targetPackages."llvmPackages_${attrName}" or llvmPackages."${attrName}";

Do we need these? I believe that this is exactly what `otherSplices` is for, and that we can use self‐references directly in the scope with correct splicing behaviour, right? It seems like use of these would break the expected behaviour of `.overrideScope` under cross, so I think it would be better to drop them.

If the intent is to explicitly allow overriding this so as to build an overridden LLVM with a different LVLM’s tools, then dropping it would make that harder. I am not sure this is something upstream LLVM supports, though, or that we should support it ourselves.

We primarily use `buildLlvmTools` for `buildLlvmTools.tblgen`, which is deliberately a lightweight build to make cross‐compilation cheaper. The other uses are to get the cross right for assembling the `stdenv`s, which shouldn’t be an issue rebuilds‐wise – if you’re overriding `clang` you *want* that rebuild, and it’s pretty surprising that `(llvmPackages.overrideScope { clang-unwrapped = …; }).stdenv` doesn’t use your overridden Clang.

`targetLlvmLibraries` is used for `libcxx`, `libunwind`, and `compiler-rt`. These should be lightweight rebuilds, and I think `(llvmPackages.overrideScope { compiler-rt = …; }).stdenv` should not rebuild Clang even with it removed.

However, I realize that ROCm rebuild avoidance may require this temporarily. My preference there would be for ROCm to explicitly do `pkg = (prev.pkg.overrideAttrs …) // { __spliced = prev.pkg.__spliced // { inherit (llvmPackages_base.pkg.__spliced) buildHost; }; };` where required, to localize the hacks.

If that’s not possible and we need to keep `buildLlvmPackages` and `targetLlvmPackages` at least temporarily, then we should either use them to define `otherSplices`, rather than using `generateSplicesForMkScope`, or we should default them based on the output of `otherSplices`.

(Sorry for not catching this before all the rebuild avoidance! I am happy to help with the consequences of this.)
