From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Tue, 26 Aug 2025 19:51:47 +0000
Message-ID: <437208.c3225533534@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3225533534
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By “changes to kernel packaging”, I mean things like [#423933](https://github.com/NixOS/nixpkgs/pull/423933) that want to be batched with update PRs like [#435344](https://github.com/NixOS/nixpkgs/pull/435344). Those are relatively rare compared to changes to stuff that affects the test driver, I think, so the main thing that is being _batched_ on the branch would not be kernel updates. 

tbh, I think #423933 was wrong on master, no matter whether you batch or not. It has more than 4k rebuilds (+ the NixOS tests) and does not seem to be time-sensitive at all. Compare that with #435344, with which it would be batched together which has... 1k rebuilds. That doesn't make sense to me.

Imho, #423933 should have gone to staging. There was nothing critical about it. It's hard to say "500 rebuilds is the rough rule for master, with exceptions for security critical stuff" - and then do 3k more rebuilds at once without security impact.

One more reason for me, to call that branch kernel-*updates*, because that's what is the goal there. Not everything related to the kernel, only the updates.

> As I said, kernel updates happen on a roughly weekly basis, so things like QEMU and `ruff` can hit the channels much more quickly batched together with kernels than they could going into `staging`. So I guess I would say that the rough defining batching criteria is rebuilding NixOS tests – whether by changing things that are used on all NixOS systems or by changing the test driver itself – and that kernel updates just happen to be the PRs that will always be catching the train (and will be the trigger for merging into `master`).

Ok, then I misunderstood your latest comment. But to *me*, that indeed sounds like everything that defines this branch is.. the kernel update :)

The kernel updates decides the pace in which this branch is merged, *every* kernel update goes to this branch.

*Some* nixos-test-driver changes can take the quick route and join this train on that branch, others will have to go to staging. These can be merged into that kernel branch and be merged whenever the kernel team decides to merge that branch the next time.
