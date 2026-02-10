From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Tue, 10 Feb 2026 03:32:51 +0000
Message-ID: <487363.c3875124488@nixpkgs.nixlore.dev>
In-Reply-To: <487363@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#issuecomment-3875124488
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And the developer pinning the version in his flake is much better than having three different versions of abc in two repositories. Am I missing something?

You have to override the `abc` input *for each thing that depends on it*, not the global version, that's exactly the point!

The problem is that almost all tools want the version of ABC they specify, due to it being the version that is actively tested by their projects. The only reason I added it as a separate binary originally many years ago was because, frankly, I did not truly understand this.

Looking at the bugfixes in the `yosys-experimental` branch, I count at least 2 changes [such as this](https://github.com/berkeley-abc/abc/commit/fa7fa163dacdf81bdcb72b2d2713fbe9984b62bb) that were originally fixed in that branch, and only then were later fixed/replicated in upstream abc (which was consequently then later pulled in by merging upstream into their fork), but I don't think all of them have been, I didn't look closely: https://github.com/berkeley-abc/abc/compare/master...YosysHQ:abc:yosys-experimental

This is a prime example &mdash; a bug that caused BLIF file reading to fail for a user, so this workaround was used, and if we accidentally picked up a version of Yosys that had this change via submodule, and then used a version of ABC that *did not* contain this fix &mdash; then the only thing we are doing is making things worse for users and the people who have to figure this mess out. Also, the recent frequent merges from upstream Yosys are fairly recent I think -- if you go back into 2025, you'll see it's much sparser in terms of updates; I am not sure if we can rely on "weekly abc updates" as a guarantee. And OpenROAD updated *twice* in all of 2025!

It is also important to understand broader considerations: my understanding based on my experience working around the Yosys code and using it a lot is that, ABC as a project is rather old in the tooth and it suffers from being a very old codebase written by a single (very talented) person, largely a vehicle for research. One of the Yosys developers at minimum has long wanted to replace it with a built-in LUT mapping system. The health of the codebase is relatively poor compared to what would be expected of modern C/C++ codebases: it uses a rather archaic style, often is filled with trivial warnings that indicate real bugs (e.g. poor portability due to poor handling of sized types, hence so many WASM patches), has nearly no comments, and has *basically no tests*. The _de facto_ testing strategy is "People try it and report bugs." As it stands, I think most projects use it because the developer is a nice guy, synthesis algorithms are very difficult and very useful, and it isn't crazy difficult to integrate. Not because it is extremely polished. If ABC was a vibrant and healthy project with a lot of knowledge and people a robust testing strategy backing it up, I might feel differently about this whole thing. As it stands, I believe making this change carries active risks with few upsides.

I strongly suspect that if we asked upstream, the Yosys developers at minimum would strongly advise that we not do this &mdash; they, in particular, would likely even ask us *directly* to not to do so if at all possible. It is not really a matter of whether it's "clean" or not; it's a matter of meeting user (and developer!) expectations, due to the risk profile that is commonly attached to this kind of software.

(Also, ignoring all this and going back to the original question &mdash; the idea that users of nixpkgs should have to go fish out the version of `abc` from the tools they rely on so they can then override it in `flake.nix` manually, so they can then rebuild the software, so they can then match what upstream tests against... and then having to think about this every time they update their `flake.lock`... This just isn't realistic or sustainable for users.)

> If you are really adamant that your hardware works you could also go the acl2 way, include the hardware and test it. This way each commit breaking it would be found by a nix-review.

My experience is that asking random Nixpkgs contributors to handle the burden of these kinds of complex integration failures (on a very non-software topic that few have experience in) is not going to work well and will just lead to bitrot. There is already plenty of downward pressure to e.g. run the leanest CI tests possible to save builder time, reducing assurances. The incentive structure is not there.
