From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/tests/strings.sh: accept Nix and Lix error wording
Date: Thu, 15 Oct 2026 00:31:27 +0000
Message-ID: <574183.c6181567627@nixpkgs.nixlore.dev>
In-Reply-To: <574183@nixpkgs.nixlore.dev>
References: <574183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574183#issuecomment-6181567627
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we should remove the regex altogether; the fact that Nix fails is more important than the error message it emits, and that would make the test more future-proof.

Agreed, I will pursue @xokdvium's suggestion here, as I didn't author the code, I did not want to assume your intent here in the test code.

> 
> If writing unit tests that check error conditions requires one to verify those tests under both Nix and CppLix, I'm going to be marginally less likely to write such tests. But as long as we (NixOS/nixpkgs) consider CppLix to be supported as a ‘tier-one’ implementation, we may as well enforce it.

I also don't think that test authors should have to verify errors paths under two (or more) implementations by hand and I think it's a loss you would stop writing tests for that. I believe putting more than one implementation in CI make the conditions easier to write because you stop chasing what needs to be run to write it and it helps knowing when the conditions is too depend on a specific message.

On the bigger question of whether this PR is a proxy for "is Lix a tier one" implementation, I think you are getting the wrong impression here. This brittleness is symmetric with CppNix itself, that is, past versions of CppNix which are supported are broken by this change. The fix proposed here stands on its own.

If adding Lix to the CI is contentious, I'm happy to split it into another PR and leave the call to the nixpkgs-ci team; I surmise this would improve the quality of the tests because it brings diversity and will help making tests more robust including for previous CppNix versions.

> I question the wisdom of continuing this support, but that's a much bigger conversation, and we probably haven't yet encountered enough pebbles like this to offset the value of having an alternate implementation our infra can flip to when it's useful to us. Someone should be accumulating these pebbles, though. Not sure who; maybe @NixOS/nixpkgs-ci?

On the pebbles, rather than leaving it to an unnamed "someone" or to the nixpkgs-ci team, I'm happy to own it if someone is willing to walk me through what does it entail. As proven by this PR, I opened the cleanup, and if we want it, a small guard (wrt to CI costs) so the next wording change is caught by CI instead of our downstream CI.

Finally and interestingly, I think what you are questioning here is the nixpkgs' decades-scale reproducibility promise, whether we (@NixOS/nixpkgs) are willing to depend on a single evaluator's continued buildability and stable semantics, or want a second implementation as a hedge. Back when I was maintainer of CppNix in Nixpkgs, we did not have this choice.

I think I'm curious about @xokdvium opinions on this last topic given his involvement in CppNix.
