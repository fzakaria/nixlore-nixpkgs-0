From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/merge-group: init
Date: Tue, 05 Aug 2025 14:53:39 +0000
Message-ID: <431146.rc2254605824@nixpkgs.nixlore.dev>
In-Reply-To: <431146.rc2254339258@nixpkgs.nixlore.dev>
References: <431146@nixpkgs.nixlore.dev> <431146.rc2254339258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431146#discussion_r2254605824
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -142,6 +142,7 @@ jobs:
>      # WARNING:
>      # Do NOT change the name of this job, otherwise the rule will not catch it anymore.
>      # This would prevent all PRs from merging.
> +    # Needs to be the same as in merge_group.yml.

> Yes, we’d of course still run the pre‐merge checks, although I hope we can run more expensive checks solely in the merge queue in future. But – I don’t think this breaks auto‐merge at all!

Well it disallows auto-merging as in "auto-entering the queue when PR CI passes", but I see your point as well, that the merge queue acts as an auto-merge as well.

> We can also arrange to cancel the PR CI upon queue entry, to save more concurrency resources,

We'd need to be very careful not to do the same the other way around, aka canceling the merge group workflows when new events happen in the PR. Or alternatively... this could be a feature, leading to automatic cancellation of the merge queue for this PR.

> though we’d want to be careful to not disrupt things relevant to labelling there (the versions of the jobs in the merge queue could themselves do the labelling too).

That's not going to work well, I think. The [`merge_group`](https://docs.github.com/en/webhooks/webhook-events-and-payloads#merge_group) event context doesn't have information about the Pull Request in question.

Also the workflow runs on the commit sha of the merged commit, thus we can't find the artifacts for this workflow with the labeler job. Thus anything that Eval produces here is useless for labeling purposes. Labeling will have to happen *in* the PR.

> Because we’re talking about _halving_ the time spent on the critical chain for merge. That buys us a lot of headroom to check more things. “Push a conflict‐prone automated zero‐rebuild treewide, wait a few minutes for eval to check the rebuilds, oops it’s conflicted again” is a pretty common occurrence, and the consequence is that we often just skip the final eval on them. A merge queue would ensure that eval cannot break as a result of entering the queue so greatly reduces the risk (and we could, e.g. check a label on the PR or a tag in the commit message for “this is intended to be zero rebuilds” inside the queue and reject it if it’s violated, too).

I see your point for conflict-prone automated treewides. I wonder how they interact with merge queues and the "jump the queue" feature, though. I assume you should be able to:
- cancel the existing queue
- rebase on latest master and run your automation
- run CI in you PR
- jump the queue

And all of that with a rather low probability of hitting another merge conflict. But maybe that doesn't work well.

> Pre‐merge CI is purely advisory, because it cannot ensure anything about the merged state. The merge queue is what can actually reliably gate the state of the branch after merge. Therefore, after we check everything in the merge queue, there is no reason for pre‐merge CI to gate anything at all.

Hm, not entirely true. We do have some kinds of checks that are semi-required by design. Currently that's the "check cherry-picks" job. We require this job to run and succeed (for the error cases) and we require the committer to dismiss the automated review (for the warning cases). We surely want to run this check to completion before merge.

Also, since we don't have any information about which commits belong to the "current PR" in a merge group (due to the absence of PR information to begin with), it will be hard to run any commit message checks in the merge group event. We can't check the whole range between base and head commit, because that might include commits from earlier PRs in the queue. And we sure don't want to kick out a later PR, because an earlier PR doesn't adhere to these checks.

So, I do still see some kinds of checks which should be *required* before joining the queue. It might not need to be full Eval, though.
