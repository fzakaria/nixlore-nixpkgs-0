From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:26:19 +0000
Message-ID: <440534.rc2326225651@nixpkgs.nixlore.dev>
In-Reply-To: <440534.r3191022053@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.r3191022053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326225651
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/llvm/default.nix b/pkgs/by-name/op/opencl-clang/llvm/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +        mkExtraBuildCommands0 cc
> +        + ''
> +          ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
> +          ln -s "${targetLlvmLibraries.compiler-rt.out}/share" "$rsrc/share"
> +        '';
> +    in
> +    {
> +      compiler-rt = libraries.compiler-rt-libc;

Do you actually need a custom / old `compiler-rt` here? My guess, as I mentioned in other comments, is that there is no need for a full wrapped Clang executable here, but if there is and it needs to link against `compiler-rt` (for GPU output? seems unlikely to me), you can probably just use our default `compiler-rt` version.
