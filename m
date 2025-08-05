From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/merge-group: init
Date: Tue, 05 Aug 2025 17:13:43 +0000
Message-ID: <431146.rc2254898696@nixpkgs.nixlore.dev>
In-Reply-To: <431146.rc2254339258@nixpkgs.nixlore.dev>
References: <431146@nixpkgs.nixlore.dev> <431146.rc2254339258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431146#discussion_r2254898696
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

> We'd need to be very careful not to do the same the other way around, aka canceling the merge group workflows when new events happen in the PR. Or alternatively... this could be a feature, leading to automatic cancellation of the merge queue for this PR.

FWIW, you have to do it explicitly in code, the concurrency stuff doesn’t support it. So we could implement whatever policy we wanted here, really.

> That's not going to work well, I think. The [`merge_group`](https://docs.github.com/en/webhooks/webhook-events-and-payloads#merge_group) event context doesn't have information about the Pull Request in question.
> 
> Also the workflow runs on the commit sha of the merged commit, thus we can't find the artifacts for this workflow with the labeler job. Thus anything that Eval produces here is useless for labeling purposes. Labeling will have to happen _in_ the PR.

Hmm. GitHub’s UI shows what PRs a commit is part of (so I’d presume it’s accessible through the API too), and we can descend from the merge commit into the commits being merged. So I think looking up the corresponding PR is viable. Whether it’s worth the effort, I don’t know.

> I see your point for conflict-prone automated treewides. I wonder how they interact with merge queues and the "jump the queue" feature, though. I assume you should be able to:
> 
> * cancel the existing queue
> * rebase on latest master and run your automation
> * run CI in you PR
> * jump the queue
> 
> And all of that with a rather low probability of hitting another merge conflict. But maybe that doesn't work well.

My experience was that waiting for eval to see rebuild numbers was somewhat likely to lead to more conflicts in the truly big treewides even before we had required checks or the merge queue. OTOH I think eval got faster since then.

But mostly I think it’s strictly redundant; if we’re checking things in a queue, everything redundant to that outside of the queue ultimately has strictly advisory lint status. We can’t stop people putting up broken PRs; what we care about is preventing them from landing. Merge queues inherently result in some decrease of merge velocity, and I think we can get some of it back by not blocking entry into the queue and cancelling redundant jobs.

> Hm, not entirely true. We do have some kinds of checks that are semi-required by design. Currently that's the "check cherry-picks" job. We require this job to run and succeed (for the error cases) and we require the committer to dismiss the automated review (for the warning cases). We surely want to run this check to completion before merge.

It could still just boot the PR out of the queue if it’s not happy, right? But I agree that it’s benign to require checks that should only take a few seconds anyway.
