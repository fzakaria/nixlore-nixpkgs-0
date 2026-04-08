From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 22:49:41 +0000
Message-ID: <507676.c4210197610@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#issuecomment-4210197610
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another concrete worry is that merging and tracking the tech debt is more work than simply getting it right.
And I don't think all of them have to be perfect before merging, but we should at least have a critical look at these changes, figure out root cause fixes where possible, and where it's not we could still choose to track those few and get more input from others.

What is the "tech debt" you are afraid of needing to track? The "or $default" pattern seems trivial to see and there's only ~40 of them needed tree-wide. That's not too bad, I think?

It's also not at all in conflict with talking another critical look, fixing root causes and layering issues, etc. But this could happen async in dedicated PRs with the benefit of already having a test that exercises the minimal evaluation set then.

> I think the best next step is to have another look at the changes and turn them into commits that move config definitions to the modules that best represent their use case.

I did take quite a few looks before I arrived at this deliberately simple, mechanistic solution. You'll notice that I put option reads and setting options into separate PRs as they follow different patterns.

I am happy to take another look and then another one if needed. But I'd like to have some limit/upper bound on the outstanding tasks.
As "turn them into commits that move config definitions to the modules that best represent their use case" is somewhere between "already done" and "impossible to implement", depending on the exact definition of "best" :-P 

And it often comes down to a judgement call; and much more heterogeneous changes to review.   And while I enjoy discussing those just as much as every other nixpkgs contributor, I think the subjectivity of the those quickly turn "arguably fairly simple changes" into something more involved (while blocking the overarching goal of minimal nixos evaluation for another few years).

The [comment on polkit and systemd above](https://github.com/NixOS/nixpkgs/pull/507676#discussion_r3051349742), for example, is not completely trivial IMO. Neither should probably depend on the other? So would NixOS be better if we had a dedicated integration module between those two, even if it may just contain those 4 lines? Or would we still need the technical debt of using "or false" to check whether the other module is loaded, if we keep that config in either polkit or systemd modules? Happy to discuss, but separate issue to minimal nixos evaluation.

Others, such as pulling out boot.isContainer *are* most probably trivial. But that's also not _negatively_ affected by the PR at hand, so could be done independently while keeping this PRs diff cleaner. Cleaner diffs means easier reviews, means less breakage for our  NixOS production use cases :)
