From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: block PRs targeting master which have too many rebuilds
Date: Tue, 02 Sep 2025 19:23:05 +0000
Message-ID: <439634.c3246522463@nixpkgs.nixlore.dev>
In-Reply-To: <439634@nixpkgs.nixlore.dev>
References: <439634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439634#issuecomment-3246522463
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am wondering how this will work with merge queues – you can have a PR that is low‐rebuilds, queue it up, and then `staging-next` lands with a change that makes the package you touched a mass rebuild, and now in the queue it’s a mass rebuild suddenly. I guess it should be booted out of the queue and have CI run again to update the labels/add the blocking review in that case, so that the judgement can be made explicitly?

Not directly. If you queue up your change first, then staging-next would be queued *behind* it. But for staging-next, we always assume that the rebuilds don't matter. So this is the same case as the one you mentioned afterwards:

> Another awkward situation is related to this: merging a small update on `master` that causes a mass rebuild _during_ `staging-next`. This has happened a couple of times in the past few months. I am not sure if it is worth trying to prevent in CI or not.

The first case would be: Your PR is low-rebuilds, staging-next is merged - and without you running another eval you put it into the merge queue. Note: It doesn't have to be the merge queue - this can already happen at any time.

We do have logic in the check-cherry-picks job that works roughly like this: Only post a new review, if there is no old review with the same content that had already been dismissed. Aka the review job checks whether the current list of failures had "already been accepted via dismissal".

Ideally, we'd do the same thing: The Merge Queue runs the same set of checks, and confirms that the results it gets have been dismissed in the same form. If they don't match - throw the PR out of the queue and let the committer have a look at the new review. There is one problem, though: I'm not sure how easy it is to match up the changes in the Merge Queue with the PR itself. We discussed this elsewhere already. As a starter, the [`merge_queue` event context](https://docs.github.com/en/webhooks/webhook-events-and-payloads#merge_group) doesn't have any info about the PRs. So these would have to be looked up via the commits in question. It's hard to tell in advance whether that will work... or whether it will result in another "GitHub 🤦" moment.
