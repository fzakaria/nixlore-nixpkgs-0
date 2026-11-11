From: "ewoodbury" <ewoodbury@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 10:59:46 +0000
Message-ID: <583926.rc4537053815@nixpkgs.nixlore.dev>
In-Reply-To: <583926.rc4536551577@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev> <583926.rc4536551577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#discussion_r4537053815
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

The wrapper already passes `-nostdlibinc` in `cc-cflags`, next to `-resource-dir`. That flag does not clear the C++ include path. `-nostdinc` and `-nostdinc++` do. The passthru test compiles `<sycl/sycl.hpp>` with that `-nostdlibinc` still on the command line, and the headers come from `-cxx-isystem`.
