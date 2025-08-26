From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Tue, 26 Aug 2025 19:06:06 +0000
Message-ID: <437208.c3225391602@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3225391602
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Understood. In that case, I think the branch should indeed be `kernel-updates` or similar, aka with "kernel" in the name, since that's the main focus and the others are just coming along, but could also go to staging for the same effect.

I am not sure… I think we are likely to batch up more for test driver reasons than for kernels. Changes to kernel packaging are less common than changes to random Python stuff or QEMU or whatever (though they do happen and we have had recent mishaps). So it would be `nixos-test-driver-updates`, but that’s not really a thing that gets *updated* per se, and kernels also don’t affect the driver itself, so… `staging-nixos-tests`? I would be fine with that, though `staging-nixos` seems more elegant to me.

> With [NixOS/org#118](https://github.com/NixOS/org/issues/118) and https://github.com/NixOS/nixpkgs/blob/master/ci/README.md#branch-classification in mind: Should this branch be similar to other development branches as in: no force push, no deletion, merging master into it regularly - or should it be more like python-updates, perl-updates and such: just have a name for a hydra jobset, but force push on the next iteration?
> 
> If the latter, the name should be `wip-kernel-updates`, if the former, we should add the respective branch protection rules and auto-merge jobs.

I think there wouldn’t be any jobset, since the jobs would just happen on merge into `master`. I think no force push and no deletion seems fine, since the PRs to actually do the kernel update would presumably be separate from ones to merge the batch into `master`, but kernel maintainers should be the ones to judge there.

> We could realistically only do this... with a pinned nixpkgs for pkgs. Otherwise we risk running into stdenv rebuilds and such. If we can make the current checkout's nixos test driver work with the last `pkgs` from `ci/pinned.json`, then it should not be too many rebuilds for the simple test and could work.

Could just set a relatively strict timeout and skip it on `staging`, right?
