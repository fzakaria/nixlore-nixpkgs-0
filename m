From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cachix on darwin
Date: Sat, 15 Nov 2025 21:32:56 +0000
Message-ID: <461651.c3536921933@nixpkgs.nixlore.dev>
In-Reply-To: <461651@nixpkgs.nixlore.dev>
References: <461651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461651#issuecomment-3536921933
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be the result of a combination of the darwin SDK update and the runtime linker changes in GHC https://gitlab.haskell.org/ghc/ghc/-/merge_requests/12264.

`cachix:cachix-test` [successfully builds](https://github.com/cachix/cachix/commit/569b019651449bb5899a877f768c6bc62b7349b6) against nixpkgs-unstable using an older GHC 9.10.1 which doesn't contain the above linker changes.

I have also managed to build both `cachix` and `hercules-ci-agent` by [patching GHC to load libraries with the `RTLD_GLOBAL` flag](https://github.com/sandydoo/nixpkgs/tree/patch-ghc-dlopen). This resolves the weak references.

These linker changes seem to be performance-related improvements for ghci on darwin. `RTLD_LOCAL` is used to be able to reload libraries dynamically.  I'm not sure what needs to be done there to fix this.
