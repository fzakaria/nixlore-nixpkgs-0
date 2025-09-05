From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:31:14 +0000
Message-ID: <440534.rc2326235822@nixpkgs.nixlore.dev>
In-Reply-To: <440534.r3191022053@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.r3191022053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326235822
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/llvm/llvm/default.nix b/pkgs/by-name/op/opencl-clang/llvm/llvm/default.nix
> @@ -0,0 +1,369 @@
> [...]
> +      ./no-pipes.patch
> +      # fix RuntimeDyld usage on aarch64-linux (e.g. python312Packages.numba tests)
> +      # See also: https://github.com/numba/numba/issues/9109
> +      (fetchpatch {
> +        url = "https://github.com/llvm/llvm-project/commit/2e1b838a889f9793d4bcd5dbfe10db9796b77143.patch";
> +        relative = "llvm";
> +        hash = "sha256-Ot45P/iwaR4hkcM3xtLwfryQNgHI6pv6ADjv98tgdZA=";
> +      })

Only relevant for AArch64.
