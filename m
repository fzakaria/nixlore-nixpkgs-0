From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Wed, 24 Jun 2026 05:25:42 +0000
Message-ID: <534652.rc3464742393@nixpkgs.nixlore.dev>
In-Reply-To: <534652.rc3463832342@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.rc3463832342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r3464742393
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/stale-conflict.js b/ci/github-script/stale-conflict.js
> @@ -0,0 +1,126 @@
> [...]
> +  item,
> +  events,
> +}) {
> +  // Only PRs can be merge-conflicted or drafted. Staleness is the caller's job.
> +  if (!(item.pull_request || context.payload.pull_request)) return
> +  if (!item.labels.some(({ name }) => name === MERGE_CONFLICT_LABEL)) return
> +  // Don't nudge or draft PRs the author has already parked as a draft.
> +  if (item.draft) return log('stale-conflict', 'already a draft', true)

I think we should, but i'll implement it in separate pr. Lets see first how this pr affects number of opened prs
