From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: surface auto-merge blockers in the bot's checklist
Date: Sat, 09 May 2026 12:20:27 +0000
Message-ID: <513224.rc3213134112@nixpkgs.nixlore.dev>
In-Reply-To: <513224.rc3142022605@nixpkgs.nixlore.dev>
References: <513224@nixpkgs.nixlore.dev> <513224.rc3142022605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513224#discussion_r3213134112
X-GitHub-Login: qweered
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

Thanks, all good points - addressed in the latest push.

1. **Activity events vs reviews endpoint:** switched to the reviews endpoint. The events feed needs an extra state machine to handle dismissals (track `review_id` per committer, then remove on `review_dismissed`), whereas the reviews endpoint already returns the current state of every review.
2. **Review dismissals:** dismissed reviews now surface with state `DISMISSED`, so they fall out of the actionable-state filter (`['APPROVED', 'CHANGES_REQUESTED']`) automatically - no special handling needed.
3. **Comments-only follow-up after changes-requested:** also handled naturally - `COMMENTED` isn't in the filter, so the prior `CHANGES_REQUESTED` review still wins. The block stays until the committer explicitly approves or requests changes again.

While I was in there, I migrated the existing `approvals` set to use the same reviews data and shared the fetch with `bot.js` (which was already pulling reviews via GraphQL for the approval-count labels). That removes the events dependency from `runChecklist` entirely and saves an API call per PR.
