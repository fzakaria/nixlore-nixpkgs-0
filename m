From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:30:20 +0000
Message-ID: <440534.rc2326232865@nixpkgs.nixlore.dev>
In-Reply-To: <440534.r3191022053@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.r3191022053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326232865
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/llvm/llvm/default.nix b/pkgs/by-name/op/opencl-clang/llvm/llvm/default.nix
> @@ -0,0 +1,369 @@
> [...]
> +      # tests fail with dyld errors.
> +      #
> +      # To get around this we patch `lit` to reintroduce `DYLD_LIBRARY_PATH`, when
> +      # present in the test configuration.
> +      #
> +      # It's not clear to me why this isn't an issue for LLVM developers running
> +      # on macOS (nothing about this _seems_ nix specific)..
> +      ./lit-shell-script-runner-set-dyld-library-path.patch

Only relevant for Darwin.
