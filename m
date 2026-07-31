From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: sage-tests take too long to run (24+ hrs) on aarch64-darwin
Date: Fri, 31 Jul 2026 10:37:34 +0000
Message-ID: <545650.c5141973420@nixpkgs.nixlore.dev>
In-Reply-To: <545650@nixpkgs.nixlore.dev>
References: <545650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545650#issuecomment-5141973420
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please look at the references I mentioned, in particular https://github.com/sagemath/sage/issues/25921. There is an environment variable that should help with the ext_rep.py failure (`OBJC_DISABLE_INITIALIZE_FORK_SAFETY`), and it's already set upstream, but it seems to not be effectful anymore.

The [other comment I cited](https://github.com/NixOS/nixpkgs/pull/538506#issuecomment-5085550287) also points out that increasing N is the correct fix for multi_polynomial_libsingular.pyx, and increasing the tolerance for matrix_double_dense.pyx seems fine once we briefly search the upstream bug tracker to see if there are any downsides to that.

The fact that the Singular docbuild fails on Darwin is a problem, because docbuilding is a big source of tests for Singular. Ideally the hangs/failures would be investigated and docs enabled in the main derivation. Seems like they were disabled recently, in #519859.
