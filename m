From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] getdp: 3.6.0 -> 3.6.0-unstable-2025-10-25, gmsh: 4.14.0 -> 4.15.0, adopt
Date: Tue, 04 Nov 2025 23:32:18 +0000
Message-ID: <458308.c3488377583@nixpkgs.nixlore.dev>
In-Reply-To: <458308@nixpkgs.nixlore.dev>
References: <458308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458308#issuecomment-3488377583
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can we mark it broken until 4.0 is released and someone really use it. It's more import to test the functionality than pass the build.

Mate, not cool. I understand @iedame does *a lot* of cmake fixes, and that is monotonous work. However, having reviewed a few of those PRs, i can say these fixes are all reasonably clean and an effort is made to keep packages maintainable and up to date where appropriate. If the very first iteration of a PR adds an adoption already, it is not okay to claim someone "does not care" about a package. We should be happy about more things being adopted by motivated people, not demotivate people. Checkbox-driven development is not good, but this PR does more than the bare minimum. It is a reasonable cleanup PR. Cleanup for which *you* did not want to invest the time, neither fixing the cmake nor adjusting all the other current best-practices. You don't need to fix anything either, but make up your mind: either you fix things, then you get to have a say - or you let things go their own way, then you can't complain if someone picks up the slack.

Now if you have actual reproducible issues with this bump to an unstable version, i am happy to hear those. But lacking those issues, i don't see how a broken package would benefit anyone more than an unstable-versioned package. In the case you do have breaks caused by this that require a revert, we should not roll back to 3.5.0, but instead figure out what source tree version was 3.6.0 and use that revision, then patch on top of that. If the website had listed a release, chances are upstream just forgot to add the git tag.

I will say though: If 4.0.0 is not released yet, the unstable tag should be `3.6.0-unstable-...` according to our package readme: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

It is on @iedame whether they reopen and finish this. I'd be happy to review too. In general i believe changes should have a documented *reason*. Update and fixing something broken is an inherent and good reason. Fear of breakage (on something that is already broken) is not a good reason, barring documented reproducible fallout.
