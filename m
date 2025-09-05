From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:27:30 +0000
Message-ID: <440534.rc2326227694@nixpkgs.nixlore.dev>
In-Reply-To: <440534.r3191022053@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.r3191022053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326227694
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/llvm/default.nix b/pkgs/by-name/op/opencl-clang/llvm/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +      # pick clang appropriate for package set we are targeting
> +      clang = tools.libstdcxxClang;
> +
> +      libstdcxxClang = wrapCCWith rec {
> +        cc = tools.clang-unwrapped;
> +        extraPackages = [ targetLlvmLibraries.compiler-rt ];
> +        extraBuildCommands = mkExtraBuildCommands cc;
> +      };

Is it expected that this won’t work with libc++ on Linux?
