From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Tue, 12 Aug 2025 15:23:23 +0000
Message-ID: <433057.c3179820184@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3179820184
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that's what I intend to change. My intent is to explicitly say "we do _not even want_ to fully support Nix 2.18".
> 
> I see no value in it. Updating an older install in one step instead of multiple.. seems not convincing enough for me. Not convincing enough for me to have to _guarantee_ it. Chances that it will work are extremely high anyway, because we are testing both Lix and Nix now. The combination of both gives us a reasonable verification for the fork point as well - mistakes, unintended or intended changes would have to happen across two different codebases.

Well… I think there are quite a lot of eval regressions in those middle Nix versions that were fixed in both Lix and Nix since. I think chances it’ll work are certainly good, though, yes, which is why I think a reactive approach to addressing issues is fine.

I agree that requiring stepwise‐ish upgrades seems fine, but I do think we probably want a release or two’s slack given Hydra deployments building multiple Nixpkgs versions and so on. I also think this is something we’d want to document, and in fact potentially warn about with *more* version checks, to determine if a user is “skipping a release” in a way we don’t guarantee will work, so as to inform them about the intended upgrade path.

Basically, I think this is a defensible position, but I also think it’s a further change, rather than just documenting that status quo now that we’re declaring 2.18.

> Saying "we _want_ this to be supported", but not doing anything for it seems pointless to me. I think it's enough to test all Lix / Nix versions for Eval like we currently do. And once we commit to **not** testing Nix 2.18 explicitly, we are also saying, that we don't want to _fully_ support it.

This is probably the core of our disagreement, unless we just take different implications from “fully support”. I think it is inevitable that we will say we want to fully support things but that it will not be practical to exhaustively test them, because there are more combinatorial factors than just the version. (I gave case‐sensitive stores as an example on the build end for macOS; for an eval one, there are also differences in regex handling in supported versions, depending on what C++ standard library implementation is used. )

So it seems inevitable to me, at least for now, that we will have configurations we want to support but do not have automatic end‐to‐end testing of the entire system to cover. This is a second tier of practical support insofar as issues will only be fixed reactively rather than proactively, but I think any issues that crop up with such configurations would be still be legitimate bugs we should fix, and treating them as bugs we should fix rather than WONTFIX issues is precisely the thing we’d be “doing for it”. The [cache statistics](https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3151996069) do show a substantial portion of requests from Nix versions between 2.18 and 2.24 – more than requests from Lix users, even.

> That being said, I think the outcome that I am hoping for from this discussion is more of "We don't intend to explicitly test with Nix 2.18". I don't want to go that way (testing Nix 2.18), I'd like us to commit to the "we test everything that is available in Nixpkgs" approach.

Yes, I agree with that. It does not seem worth the resources and maintenance effort. The most likely source of issues would be language features added after Nix 2.18, which a Lix check should reasonably cover. (Well, I agree with “not testing things not available in Nixpkgs”, at least; I don’t know if it makes sense to spend a ton of eval resources on checking a bunch of separate Lix versions for every PR in the merge queue, for instance – and anything we don’t do in the merge queue is a second tier of support already.)

> Whether we use features or minver for the sanity check, I don't really care - it just resonated with me a lot when it was pointed out that minver doesn't make much sense conceptually anymore.

I agree that we are entering a “post‐minver” era of sorts, in that it seems very unlikely we would ever just declare free reign on everything post‐2.18 Nix decided to add/change at this point. And I agree that feature testing is the way forward. I think, though, that we are in a transition period where it does make sense to treat Nix 2.18+ as legitimately supported, and that moving away from version checks to feature checks entirely will depend on what that features is, how detection of it ends up looking, and perhaps better communication or tooling about how to do stepwise upgrades. And I also think that this would be a further change, warranting its own discussion, than just bumping to 2.18 was. (I realize this PR is intended for that discussion!)

So far, I’m not sure there’s a single post‐2.18 language feature that we’ve had Nix and Lix buy‐in on stably exposing the same semantics for, beyond edge‐case semantic changes like integer overflow behaviour. (Maybe there is some built‐in supported in recent Nix and recent Lix that could be feature‐detected? I’ve mostly seen the Lix side taking issues with the design of new Nix built‐ins, but it’s entirely possible there is at least one thing there.)

To be clear, I’m not really opposed to the PR in the current form, I think it’s fine – I think we just differ on whether it makes a helpful difference in terms of our communication, and whether we’d even be doing the things it does at all (like checking for 2.18) in an era where we communicate an explicit list of supported implementation releases or required features.
