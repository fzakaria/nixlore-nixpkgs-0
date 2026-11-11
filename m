From: "ewoodbury" <ewoodbury@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 10:14:54 +0000
Message-ID: <583926.rc4536609969@nixpkgs.nixlore.dev>
In-Reply-To: <583926.rc4536551577@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev> <583926.rc4536551577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#discussion_r4536609969
X-GitHub-Login: ewoodbury
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/package.nix b/pkgs/by-name/in/intel-llvm/package.nix
> @@ -117,6 +118,10 @@ let
>          echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
>          ln -s "${lib.getLib self.unwrapped}/lib/clang/${self.llvmMajorVersion}/include" "$rsrc"
>          ln -s "${lib.getLib self.unwrapped}/lib/clang/${self.llvmMajorVersion}/lib" "$rsrc"
> +        # extraPackages reaches these only through the setup hook, so
> +        # `clang++ -fsycl` from `nix shell` never sees them. sycl/detail/cl.h includes <CL/cl.h>.
> +        echo "-isystem ${self.unwrapped.dev}/include" >> $out/nix-support/cc-cflags
> +        echo "-isystem ${opencl-headers}/include" >> $out/nix-support/cc-cflags

Applied in 48fc0f4a4. Both includes are on `libcxx-cxxflags` via `-cxx-isystem`, after the C++ stdlib. `intel-llvm.tests.sycl-compile-spir64-without-setup-cflags` still passes with `NIX_CFLAGS_COMPILE` cleared.

Left `include/sycl/stl_wrappers` out. I have not hit a case that needs them either.
