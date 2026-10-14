From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rustplatform.cargoSetupHook: force common system libs
Date: Wed, 14 Oct 2026 04:34:06 +0000
Message-ID: <537108.r5513108469@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108#pullrequestreview-5513108469
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

we very much want this. we agree that this whole way of having to special-case every package is pretty awful, but this is a very reasonable interim solution that we think will massively improve the status quo. ideally long-term (a) the ecosystem would be better and (b) we could get `fetchCargoVendor` to respect `default-crate-overrides`, but we're not there yet and that's fine. this is a marked improvement.

the diff looks good, and we've tested a solid number of these libraries. not every single one yet, but we've been testing this stack rebased on top of bfec9da48e10ef320be8a646c958f66d92fb40af, and this seems to do a good job of effectively detecting many of these dependencies. we've also tested the opt-out behavior, which appears to work correctly.

(mostly parroting grimm, but our thoughts on shipping this.) in our mind, there are roughly two ways we could land this sort of change:
- proactive fixes: the ideal would be that would could automatically scan nixpkgs for affected packages, and make the sort of mechanical changes we need to in order to adopt this. the tracking issues at #570943 do some of this. however, combined with the fact that those lists have some false positives (and adding unused dependencies is a much less noisy failure mode (this is a bad thing)), and that we do not have the tooling to do the automated migration of `callPackage` arguments and the build inputs list, i don't think we have the machinery for this to be feasible. we do not want to block this improvement on that machinery mayyybe appearing at some point, or a slow manual migration from just a few contributors.
- reactive fixes: this kinda sucks, in that it's mostly boring and mechanical changes that are fairly trivial to both detect and apply. however, since we don't currently have a way to automate this, this is also a benefit; it will be trivial for humans to fix this, and it's noisy so that it won't silently fail. it will be a lot of work in total, but we can distribute this load and the fixes are very easy to both produce and verify, so this seems fine.

we think that we absolutely want this for 26.11, and the upcoming zhf is indeed a solid time to deal with this. it will likely affect a lot of people, but we're willing to gamble a few days of breakage in exchange for a much better state going into the next release cycle. so we think think is an acceptable tradeoff, in the absence of a better solution for an automated treewide. (but if someone wants to cook up the machinery to do that automated argument passing + verifying that it's not a false positive in the next few weeks, please do! it's never too late.)

same as grimm, we'll run test builds of our system over the next night or two and try to get any major fixes in. based on marie's tracking issues, we'll also try to look at the most widely used packages and knock those out early, either in this pr prior to merge or once this is sent to staging-next. we (all of us in the thread) *will* miss many things pre-merge, but that's fine. we::whispers'll be around during and after the staging-next cycle, and we're happy to both make and review fixes for these during that cycle or after.

that is all to say: yes please.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
