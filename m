From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Sun, 06 Dec 2026 01:01:49 +0000
Message-ID: <591060.c7448844332@nixpkgs.nixlore.dev>
In-Reply-To: <591060@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#issuecomment-7448844332
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad to see GHC bootstrap work!

---

> > what's the length of the final bootstrap chain, in terms of build time?
> 
> About 4 hours for a cold build of the whole chain on a GitHub Actions runner: Hugs, MicroHs, GHC 6.2.2 through five stages, and the tests.

The question is about the "final" chain, which I think contains the GHCs **after** 6.2.2.  According to the [author][1], there are 12 GHCs between 6.2.2 and 9.14.1.

[1]: https://discourse.haskell.org/t/what-s-needed-to-bootstrap-ghc-with-hugs/6205/83

One thing I would like to mention is that, according to the current GHC [policy][2], newer GHC probably needs a longer bootstrap chain.

> Two-release policy.  Every release of GHC must be bootstrappable with the most recent minor release of the two most-recent major releases of GHC.

[2]: https://gitlab.haskell.org/ghc/ghc/-/wikis/working-conventions/releases

---

I think the maintenance concern is legitimate.  You do not get a frozen bootstrap chain for free.  For example, it is not frozen in this PR.
