From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/merge-group: init
Date: Tue, 05 Aug 2025 14:27:53 +0000
Message-ID: <431146.rc2254534937@nixpkgs.nixlore.dev>
In-Reply-To: <431146.rc2254339258@nixpkgs.nixlore.dev>
References: <431146@nixpkgs.nixlore.dev> <431146.rc2254339258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431146#discussion_r2254534937
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -142,6 +142,7 @@ jobs:
>      # WARNING:
>      # Do NOT change the name of this job, otherwise the rule will not catch it anymore.
>      # This would prevent all PRs from merging.
> +    # Needs to be the same as in merge_group.yml.

> I assume you mean to say that we'd still run these checks in the PR, but don't _require_ them for addition to the merge queue. The problem with that is: You can't use auto-merge anymore. Which you _can_ do right now already. I sure wouldn't want to potentially break other people's merge queue whenever I intend to use auto-merge.

Yes, we’d of course still run the pre‐merge checks, although I hope we can run more expensive checks solely in the merge queue in future. But – I don’t think this breaks auto‐merge at all!

If the queue rejects PRs that don’t meet the required checks, there’s no harm to enqueueing things before they pass, other than that CI may have to restart for things ahead of it if it gets rejected – but if you’re merging so quickly it’s probably because you want to make sure it starts to land as quickly as possible, because it’s a conflict‐prone treewide or because it’s security-critical and you would *really* like to kick the channel eval on Hydra as soon as possible. Or because you just made a minor final fixup and the expected probability of CI rejection is low enough that booting out the few things in front of it in the queue if you messed up is just not that expensive.

We can also arrange to cancel the PR CI upon queue entry, to save more concurrency resources, though we’d want to be careful to not disrupt things relevant to labelling there (the versions of the jobs in the merge queue could themselves do the labelling too).

> Even if you meant "run CI, but don't _require_ it," I'm also skeptical of that: if we're running CI anyway, and it fails, why would we want to enqueue that PR?

Because we’re talking about *halving* the time spent on the critical chain for merge. That buys us a lot of headroom to check more things. “Push a conflict‐prone automated zero‐rebuild treewide, wait a few minutes for eval to check the rebuilds, oops it’s conflicted again” is a pretty common occurrence, and the consequence is that we often just skip the final eval on them. A merge queue would ensure that eval cannot break as a result of entering the queue so greatly reduces the risk (and we could, e.g. check a label on the PR or a tag in the commit message for “this is intended to be zero rebuilds” inside the queue and reject it if it’s violated, too).

The duplicate required checks is just a bizarre design flaw of GitHub merge queues. Pre‐merge CI is purely advisory, because it cannot ensure anything about the merged state. The merge queue is what can actually reliably gate the state of the branch after merge. Therefore, after we check everything in the merge queue, there is no reason for pre‐merge CI to gate anything at all.

> We can configure how each version runs, based on event (`pull_request` vs `merge_group`), but we cannot have it required only for the queue. The closest we could get to that would be to unconditionally skip the "no PR failures" job on the `pull_request` event, such that it is always considered successful.

Yes, that’s how it’s done. It’s a well‐known trick, there are blog posts and so on. See Jujutsu’s CI for how I implemented it there:

* https://github.com/jj-vcs/jj/blob/cc0667e4394ad1dc95fdeffb0563e11d6a41c00a/.github/workflows/required-checks-hack.yml
* https://github.com/jj-vcs/jj/blob/cc0667e4394ad1dc95fdeffb0563e11d6a41c00a/.github/workflows/ci.yml#L318-L345

It’s very silly that GitHub requires a hack like this to get the sensible behaviour of a merge queue, but it’s just yet another weird artefact of GitHub Actions – merge queues are not meant to double your CI time by enforcing a check that doesn’t work before following it up with the check that does work!
