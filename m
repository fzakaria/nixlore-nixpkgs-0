From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuspell: build man pages in separate derivation
Date: Wed, 27 Aug 2025 17:13:11 +0000
Message-ID: <437567.c3229052384@nixpkgs.nixlore.dev>
In-Reply-To: <437567@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567#issuecomment-3229052384
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 1. Abusing the fact that nothing actually checks whether an attribute is an output or a passthru attribute is pretty hacky and we shouldn't be relying on this, I think. It _is_ pretty neat, but again, not something we should be doing in Nixpkgs, I feel.
> 
> Alternatively, we could work towards making sure that it will always work with either output _or_ passthru.

I can't find any reason why it would not work. There is not much stuff doing things with the man outputs, I think. We do have `getMan` which is `getOutput "man"` - but this happily returns a passthru derivation :).

> 2\. The other question is, of course, whether this is “enough” to justify splitting up a package into multiple parts.

I think this is essentially the *only* justification for every split package, right? Like all "componentized builds" have that single goal - to simplify dependency chains, which comes with reducing rebuilds.
