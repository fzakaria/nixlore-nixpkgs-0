From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/merge-group: init
Date: Tue, 05 Aug 2025 18:09:53 +0000
Message-ID: <431146.rc2255008238@nixpkgs.nixlore.dev>
In-Reply-To: <431146.rc2254339258@nixpkgs.nixlore.dev>
References: <431146@nixpkgs.nixlore.dev> <431146.rc2254339258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431146#discussion_r2255008238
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

Lots of stuff to think about, won't comment on most of it, but will keep thinking about this.

> It could still just boot the PR out of the queue if it’s not happy, right?

If we can't detect the boundaries of where a PR starts in the list of commits between `base...head` of the merge queue, then we can't say *which* PR to boot out of the queue. We might kick out *other* PRs that we didn't intend to.

(This is all about checks which don't check the current head commit, but *each commit on its own*, as it is required for linting commit messages and such)

Of course, if we *can* find out which commits belong to each PR, this would be possible but from experience so far, the following is certainly not easy:

> Hmm. GitHub’s UI shows what PRs a commit is part of (so I’d presume it’s accessible through the API too), and we can descend from the merge commit into the commits being merged. So I think looking up the corresponding PR is viable.
