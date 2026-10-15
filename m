From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/tests/strings.sh: accept Nix and Lix error wording
Date: Thu, 15 Oct 2026 01:31:19 +0000
Message-ID: <574183.c6182313748@nixpkgs.nixlore.dev>
In-Reply-To: <574183@nixpkgs.nixlore.dev>
References: <574183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574183#issuecomment-6182313748
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also don't think that test authors should have to verify errors paths under two (or more) implementations by hand and I think it's a loss you would stop writing tests for that.

Mostly what I was reacting to was the inclusion of error messages from implementations other than the official one. I like the solution you and @xokdvium settled on; this one doesn't make me marginally less likely to do anything good. 🙂

> If adding Lix to the CI is contentious

I don't contend it, at least. This is an issue for nixpkgs-ci to approve or disapprove. I'll only note that any change that could cause a PR to raise an error in CI that would not be found locally without running an unofficial Nix clone is a change that does impose some cost on contributors (the cost of resubmitting one's PR to comply), and noble as the thought is, that particular cost isn't one that the CppLix maintainers in Nixpkgs can shoulder. Determining whether that cost is acceptable is out of scope for me, as long as someone is doing the weighing and this isn't a diffusion of responsibility thing.

> Finally and interestingly, I think what you are questioning here is the nixpkgs' decades-scale reproducibility promise, whether we (@NixOS/nixpkgs) are willing to depend on a single evaluator's continued buildability and stable semantics, or want a second implementation as a hedge. Back when I was maintainer of CppNix in Nixpkgs, we did not have this choice.

Your history with Nixpkgs predates mine, I believe. So all of this I hold very lightly. But in my mind to date, the reproducibility promise applied to evaluation of Nixpkgs on ancient evaluators, not to being able to execute the unit tests or other CI infrastructure on same. (Reasonable counterargument: how does one verify this promise without running the tests? Perhaps this is not a distinction worth drawing. Still, this is the first time I can remember a concern being raised about whether Nixpkgs's shell script unit tests specifically can be executed with a decade-old Nix.)

Regardless, a policy of, ‘Let's not couple tightly to specific Nix error messages, for a variety of good reasons, only one of which is specific to CppLix users,’ seems to make everyone happy here, so that's the primary lesson I'm taking away from this.
