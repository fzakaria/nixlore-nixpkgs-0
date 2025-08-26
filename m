From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Tue, 26 Aug 2025 19:00:05 +0000
Message-ID: <437208.c3225372964@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3225372964
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Understood. In that case, I think the branch should indeed be `kernel-updates` or similar, aka with "kernel" in the name, since that's the main focus and the others are just coming along, but could also go to staging for the same effect.

With https://github.com/NixOS/org/issues/118 and https://github.com/NixOS/nixpkgs/blob/master/ci/README.md#branch-classification in mind: Should this branch be similar to other development branches as in: no force push, no deletion, merging master into it regularly - or should it be more like python-updates, perl-updates and such: just have a name for a hydra jobset, but force push on the next iteration?

If the latter, the name should be `wip-kernel-updates`, if the former, we should add the respective branch protection rules and auto-merge jobs.

---

> Evaluating all the tests on every PR would be too expensive. Instead, how about we designate one minimal test as an exemplar, evaluate that, and have CI assign a new red 10.rebuild-all-nixos-tests label to PRs that rebuild it?

Sounds doable.

> A nice piece of future work would be for CI to build that test when it changes, like it does for the manuals.

We could realistically only do this... with a pinned nixpkgs for pkgs. Otherwise we risk running into stdenv rebuilds and such. If we can make the current checkout's nixos test driver work with the last `pkgs` from `ci/pinned.json`, then it should not be too many rebuilds for the simple test and could work.
