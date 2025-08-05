From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/merge-group: init
Date: Tue, 05 Aug 2025 13:41:31 +0000
Message-ID: <431146.rc2254389999@nixpkgs.nixlore.dev>
In-Reply-To: <431146.rc2254339258@nixpkgs.nixlore.dev>
References: <431146@nixpkgs.nixlore.dev> <431146.rc2254339258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431146#discussion_r2254389999
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -142,6 +142,7 @@ jobs:
>      # WARNING:
>      # Do NOT change the name of this job, otherwise the rule will not catch it anymore.
>      # This would prevent all PRs from merging.
> +    # Needs to be the same as in merge_group.yml.

> So, in the long run, if we check everything in CI, we probably shouldn’t gate queue entry at all.

I'm skeptical of this assertion. We should still run (most) CI on unfinished/unqueued PRs, as this is a much better feedback cycle than enqueing a PR and failing a group of PRs just to see what CI would do.

Even if you meant "run CI, but don't _require_ it," I'm also skeptical of that: if we're running CI anyway, and it fails, why would we want to enqueue that PR?

At that point, the failing PR needs some attention; maybe just a rebase, maybe some actual changes, or maybe CI is broken. Either way, it shouldn't be enqueued in that state.

I could envisage postponing slow or expensive jobs until the final check in the queue, though. Assuming they are unlikely to need attention during a normal PR's lifecycle. There's a balance to be struck here between saving time+resources and only noticing CI issues _after_ a PR is queued.
