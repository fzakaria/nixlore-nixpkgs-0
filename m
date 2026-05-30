From: "R0K0R" <R0K0R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: add bare ld symlink for pseudo-cross builds
Date: Sat, 30 May 2026 23:00:07 +0000
Message-ID: <526112.c4585090611@nixpkgs.nixlore.dev>
In-Reply-To: <526112@nixpkgs.nixlore.dev>
References: <526112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526112#issuecomment-4585090611
X-GitHub-Login: R0K0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related issue (not fixed by this PR): depsBuildBuild gcc shadowing the cross cc-wrapper in PATH.

In a pseudo-cross build, nixpkgs populates depsBuildBuild with native (no -march) tools that need to run on the build machine during the build. Because build and host share the same config string, the native gcc from depsBuildBuild ends up in PATH alongside the cross cc-wrapper (which has -march=meteorlake baked in).

The problem: some build systems call bare gcc or cc directly instead of $CC. When they do, they hit the native depsBuildBuild gcc first — which produces generic x86_64 binaries instead of meteorlake ones, and more critically, doesn't have the right sysroot/glibc paths for the pseudo-cross target. Configure checks like C++ compiler cannot create executables fail as a result.

The local workaround is a setup-hook that prepends $NIX_CC/bin to PATH at the start of each build phase:

_crossCcFront() { export PATH=$NIX_CC/bin:$PATH; }
preConfigureHooks+=(_crossCcFront)
preBuildHooks+=(_crossCcFront)

This is not included in the current PR because the right upstream fix is less clear — it likely belongs in cc-wrapper or the stdenv setup hooks with a similar targetPrefix != "" && config strings match condition, but needs broader discussion about where to anchor it.
