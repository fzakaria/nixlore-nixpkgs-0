From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junixsocket{,-native}-common: init at 2.10.1
Date: Fri, 15 Aug 2025 09:04:28 +0000
Message-ID: <427538.c3191013764@nixpkgs.nixlore.dev>
In-Reply-To: <427538@nixpkgs.nixlore.dev>
References: <427538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427538#issuecomment-3191013764
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I made another pr (PR #433781) based on this PR because I was inspired by the brevity of top-level `fetchMavenArtifact`, but I rewrote it to use `src = `fetchMavenArtifact { ... }`inside`stdenv.mkDerivation`.
> > > @vog: you might want to try the same modification, see: https://github.com/NixOS/nixpkgs/compare/cb87cf22932de66cdb347958037d05f0c5bdafe6..2e37e33388ef62b367448285bb97fd559e9709cd
> > 
> > 
> > I'm not sure if we should really go that route.
> 
> What are your reservations?

This simply doesn't make any sense to me. It is cumbersome and wasteful.

fetchMavenArtifact already creates a derivation that contains exactly the files we want, in the structure we want, with the naming we want. Just the metadata is missing.

But instead of improving that function to just pass down the missing metadata, more code is written, to create another derivation, into which all binary files are copied, so now they are twice in the store, at least until the next "gc" or "optimize" action. And all that extra machinery just because the original derivation is missing an attribute.

To me, that current way requires justification. Why the hell people are doing that? It is cumbersome and wasteful. Do I overlook something?

> > Wouldn't it make more sense to instead fix `fetchMavenArtifact` to pass the metadata?
> 
> I don't really know which is the best way. But I don't see any packages in nixpkgs that are doing it that way, nor can I find any documentation that definitively says what is the best thing to do in this case.

Yes, that's what I found confusing, too. But the missing metadata explains this at least to *some* level.

> If you think you can make it work and get approved by people with more experience and authority than me, go for it. I'm curious what that would look like, so if you think it can be done I'd say it's worth doing just as an experiment.

Indeed, I'll go ahead and try to fix that in another PR, then let's see if this is acceptable, or if anyone raises valid concerns that I may have overlooked.
