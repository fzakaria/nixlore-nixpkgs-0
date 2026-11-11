From: "ewoodbury" <ewoodbury@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 11:54:19 +0000
Message-ID: <583926.rc4537542661@nixpkgs.nixlore.dev>
In-Reply-To: <583926.rc4537529131@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev> <583926.rc4537529131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#discussion_r4537542661
X-GitHub-Login: ewoodbury
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/package.nix b/pkgs/by-name/in/intel-llvm/package.nix
> @@ -117,6 +118,19 @@ let
> [...]
> +        cat $out/nix-support/libcxx-cxxflags > "$prior"
> +        {
> +          include -cxx-isystem "${self.unwrapped.dev}/include/sycl/stl_wrappers"
> +          cat "$prior"
> +        } > $out/nix-support/libcxx-cxxflags
> +        rm "$prior"
> +        include -cxx-isystem "${self.unwrapped.dev}/include" >> $out/nix-support/libcxx-cxxflags
> +        include -cxx-isystem "${opencl-headers}/include" >> $out/nix-support/libcxx-cxxflags

`sycl/detail/cl.h` includes `<CL/cl.h>`. With only `dev/include` on the command line, `#include <sycl/sycl.hpp>` still fails there. That is what `nix shell nixpkgs#intel-llvm` did, and what the test that clears `NIX_CFLAGS_COMPILE` covers. Inside stdenv the propagated input already supplies it.

The separate `opencl-headers` argument can diverge from the one `unwrapped` was built with. If this line stays, it should be that propagated derivation, not a second `callPackage` argument. Happy to drop the line if `nix shell` missing it is the intended behavior.
