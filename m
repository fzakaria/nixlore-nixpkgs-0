From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/merge-group: init
Date: Tue, 05 Aug 2025 13:21:59 +0000
Message-ID: <431146.rc2254331926@nixpkgs.nixlore.dev>
In-Reply-To: <431146.rc2254153195@nixpkgs.nixlore.dev>
References: <431146@nixpkgs.nixlore.dev> <431146.rc2254153195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431146#discussion_r2254331926
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
> @@ -0,0 +1,32 @@
> [...]
> +  no-pr-failures:
> +    # Modify this list to add or remove jobs from required status checks.
> +    needs:
> +      - lint
> +    # WARNING:
> +    # Do NOT change the name of this job, otherwise the rule will not catch it anymore.
> +    # This would prevent all PRs from passing the merge queue.
> +    # Needs to be the same as in pr.yml.

I just removed this sentence all together. It refers to "what needs to happen when this is changed?". But we don't want this to be changed *at all*, that's what the first sentence says. Even if we change it in all 3 places at the same time, we still will end up with *a lot* of PRs that still have the old status check in their list until they re-run CI. So this is really a *don't edit this, ever*, thing. No synchronization needed if it's not going to be changed.
