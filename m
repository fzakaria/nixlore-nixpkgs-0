From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 10:08:39 +0000
Message-ID: <583926.rc4536551577@nixpkgs.nixlore.dev>
In-Reply-To: <583926.patch.9045700344b8@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev> <583926.patch.9045700344b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#discussion_r4536551577
X-GitHub-Login: recutita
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

```suggestion
        # C++ only, and after buildInputs like the C++ stdlib.
        include -cxx-isystem "${self.unwrapped.dev}/include" >> $out/nix-support/libcxx-cxxflags
        include -cxx-isystem "${opencl-headers}/include" >> $out/nix-support/libcxx-cxxflags
```

Tests still pass. C compiles no longer see dev/include, and `-isystem` from buildInputs now comes first.
