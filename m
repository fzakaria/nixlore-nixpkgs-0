From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 11:11:34 +0000
Message-ID: <583926.rc4537159373@nixpkgs.nixlore.dev>
In-Reply-To: <583926.rc4536551577@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev> <583926.rc4536551577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#discussion_r4537159373
X-GitHub-Login: kilyanni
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

I remember there was some weirdness regarding `-nostdlibinc` and this package (hence why the intermediate compiler `ccWrapperStub` sets `isROCm` so that it's not actually passed by default). But seems like that was only for the intermediate one so false alarm.

Currently looking into `stl_wrapper`. I think that may be relevant for complex math operations, gonna see if I can find a failing test case
