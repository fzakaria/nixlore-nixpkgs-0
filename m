From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Mon, 07 Dec 2026 01:30:10 +0000
Message-ID: <591060.c7468929473@nixpkgs.nixlore.dev>
In-Reply-To: <591060@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#issuecomment-7468929473
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The question is about the "final" chain, which I think contains the GHCs **after** 6.2.2.

Fair, I only counted this PR.  Upstream builds each of the 12 GHCs after 6.2.2 with the one before, so the full chain is these 4 hours plus a dozen ordinary GHC builds.

> newer GHC probably needs a longer bootstrap chain

Yes, about one more step per major release.  The earlier steps don't change.

> You do not get a frozen bootstrap chain for free.  For example, it is not frozen in this PR.

Agreed.  The sources are pinned, but stdenv, Hugs and MicroHs aren't, so an update can break it; C23 already broke GMP's 2016 configure.  Then it needs a fix like any other package, and I'm signed up for that.

> might it make sense to use the pinned/frozen gcc 4.x stepping stone in the normal gcc bootstrap chain instead of normal stdenv for microhs?

I'd rather not.  minimal-bootstrap only builds on i686-linux and x86_64-linux, and GCC 4.6 has no aarch64 or riscv64 backend, so we'd lose the ports in #595759.  It wouldn't save patches either, since the GHC ones are for MicroHs and the runtime's are nearly all casts as lvalues, which gcc dropped in 4.0.  It also wouldn't freeze the chain by itself: glibc, make, perl, python, GMP, Hugs and MicroHs would still come from Nixpkgs.
