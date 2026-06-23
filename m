From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Tue, 23 Jun 2026 16:51:27 +0000
Message-ID: <534652.rc3461454623@nixpkgs.nixlore.dev>
In-Reply-To: <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r3461454623
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/stale-conflict.js b/ci/github-script/stale-conflict.js
> @@ -0,0 +1,143 @@
> +// Two-step handling of stale PRs stuck on a merge conflict:
> +//   1. Once the merge-conflict label has been present for > MERGE_CONFLICT_DAYS,
> +//      post a single comment nudging the author to rebase.
> +//   2. If that nudge is older than NUDGE_TO_DRAFT_DAYS, convert the PR to a draft.
> +// Step 2 can only run after step 1, because its timer starts at the nudge.
> +
> +const MERGE_CONFLICT_DAYS = 60 // conflicted this long before nudging (~2 months)
> +const NUDGE_TO_DRAFT_DAYS = 30 // nudge this old before drafting (~1 month)

I am open to discussing this, personally i think we should go even lower: 30 and 15 days
