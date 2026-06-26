From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Fri, 26 Jun 2026 20:38:05 +0000
Message-ID: <534652.rc3483998839@nixpkgs.nixlore.dev>
In-Reply-To: <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r3483998839
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/stale-conflict.js b/ci/github-script/stale-conflict.js
> @@ -0,0 +1,126 @@
> [...]
> +
> +  const conflict_age_days = (Date.now() - conflict_since) / DAY_MS
> +  log('stale-conflict - conflicted for (days)', conflict_age_days.toFixed(1))
> +  if (conflict_age_days < MERGE_CONFLICT_DAYS)
> +    return log('stale-conflict', 'merge conflict too recent', true)
> +
> +  const nudge = events.find(
> +    ({ event, body }) => event === 'commented' && body?.includes(NUDGE_MARKER),

To-do for me: verify it works properly with multiple nudge markers - implemented via label instead of marker
