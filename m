From: "R0K0R" <R0K0R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: add bare ld symlink for pseudo-cross builds
Date: Sat, 30 May 2026 23:39:38 +0000
Message-ID: <526112.c4585164532@nixpkgs.nixlore.dev>
In-Reply-To: <526112@nixpkgs.nixlore.dev>
References: <526112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526112#issuecomment-4585164532
X-GitHub-Login: R0K0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Related issue (not fixed by this PR): depsBuildBuild gcc shadowing the cross cc-wrapper in PATH.
> 
> In a pseudo-cross build, nixpkgs populates depsBuildBuild with native (no -march) tools that need to run on the build machine during the build. Because build and host share the same config string, the native gcc from depsBuildBuild ends up in PATH alongside the cross cc-wrapper (which has -march=meteorlake baked in).
> 
> The problem: some build systems call bare gcc or cc directly instead of $CC. When they do, they hit the native depsBuildBuild gcc first — which produces generic x86_64 binaries instead of meteorlake ones, and more critically, doesn't have the right sysroot/glibc paths for the pseudo-cross target. Configure checks like C++ compiler cannot create executables fail as a result.
> 
> The local workaround is a setup-hook that prepends $NIX_CC/bin to PATH at the start of each build phase:
> 
> _crossCcFront() { export PATH=$NIX_CC/bin:$PATH; } preConfigureHooks+=(_crossCcFront) preBuildHooks+=(_crossCcFront)
> 
> This is not included in the current PR because the right upstream fix is less clear — it likely belongs in cc-wrapper or the stdenv setup hooks with a similar targetPrefix != "" && config strings match condition, but needs broader discussion about where to anchor it.

While testing this fix, x86_64-unknown-linux-gnu-gfortran fails at stage2-bubble with configure: error: C++ compiler cannot create executables during GCC's internal configure-stage2-libcody.

Root cause chain:

1. In configure-flags.nix, disableBootstrap' explicitly opts out langFortran and langGo from --disable-bootstrap, so gfortran always does a full 3-stage GCC bootstrap on Linux.
2. GCC receives --target=x86_64-unknown-linux-gnu on a host that is also x86_64-unknown-linux-gnu — GCC treats this as a native build and runs a full bootstrap.
3. GCC's stage2 runs sub-configure scripts (for libcody etc.) that inherit PATH from the outer nixpkgs build environment. These sub-configures call bare g++ to check the compiler.
4. In the outer PATH, depsBuildBuild has placed a native generic-x86_64 gcc. Since the cross wrapper and the native gcc share the same binary names (x86_64-unknown-linux-gnu-gcc), the native one wins. This was fine on generic cross-compile setting since they had different file names. The wrong compiler can't produce valid executables for the target → failure.

While adding conditional statement such as
```
disableBootstrap' = disableBootstrap && !langGo
  && (!langFortran || targetPlatform.config == hostPlatform.config);
```
might make this works anyways, there should be a reason why prior commits forcefully bootstrap independently for Fortran and Go. I have absolutely no idea about the side effect of this fix, and this definitely need more considerations.
