From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: surface auto-merge blockers in the bot's checklist
Date: Sat, 25 Apr 2026 13:50:15 +0000
Message-ID: <513224.rc3142022605@nixpkgs.nixlore.dev>
In-Reply-To: <513224.patch.0c1c3d481397@nixpkgs.nixlore.dev>
References: <513224@nixpkgs.nixlore.dev> <513224.patch.0c1c3d481397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513224#discussion_r3142022605
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -41,6 +42,25 @@ function runChecklist({
> [...]
> +    if (
> +      event === 'reviewed' &&
> +      user &&
> +      committers.has(user.id) &&
> +      ['approved', 'changes_requested'].includes(state)
> +    ) {
> +      committerReviewState.set(user.id, state)
> +    }

1. Do we need to do this from activity events, or would it be simpler to use the reviews endpoint?
2. Shouldn't this also handle review dismissal events?
3. How does this handle a committer "requesting changes", then later posting "comments only" reviews without dismissing or approving? I'd interpret that as the reviewer intending "my earlier review still stands, but here's additional feedback".

We'd need to store more event metadata in the map, so that we can do "if dismissed `review_id` is in map, remove it". Easiest if we store the entire review event payload as map values.
