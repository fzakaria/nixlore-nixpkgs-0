From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{9102,9122}: drop
Date: Wed, 03 Sep 2025 13:43:13 +0000
Message-ID: <439323.c3249318875@nixpkgs.nixlore.dev>
In-Reply-To: <439323@nixpkgs.nixlore.dev>
References: <439323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439323#issuecomment-3249318875
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let’s drop them unless we know of a specific regression from 1X.1 to 1X.2.

@sternenseemann do you know of any specific regression for eiher `.2` release?

I see it like this:
- IIRC, 9.12.1 was problematic, it had serious problem. I don't remember the details, but I think it was advised against using it? If we can't recommend 9.12.1, we can as well drop it.
- 9.10.3 is close to being released + we are working specifically on 9.10.2 as the default compiler right now. Having 9.10.2 as the default version gives us a much better idea of whether there are problems specific to that version, because we're building all of `haskellPackages` on it. Thus, the specific need for 9.10.1 seems very low - and it's very unlikely that anyone will want to downgrade from the default 9.10.2 / 9.10.3 to 9.10.1, having to rebuild everything when they could use the cache just as well.

If you still think this is controversial and would rather not drop these versions, I can ofc remove these commits from the PR, so that we can proceed with the others at least.
