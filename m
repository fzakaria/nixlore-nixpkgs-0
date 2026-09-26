From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Sat, 26 Sep 2026 13:54:13 +0000
Message-ID: <534652.rc4111563670@nixpkgs.nixlore.dev>
In-Reply-To: <534652.rc3480556203@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.rc3480556203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r4111563670
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/stale-conflict.js b/ci/github-script/stale-conflict.js
> @@ -0,0 +1,126 @@
> [...]
> +  context,
> +  log,
> +  dry,
> +  item,
> +  events,
> +}) {
> +  // Only PRs can be merge-conflicted or drafted. Staleness is the caller's job.
> +  if (!(item.pull_request || context.payload.pull_request)) return

No normalization needed — item is context.payload.pull_request there, whose schema requires all the fields we read, and dry is true for pull_request events so it can't write regardless. I dropped the item.labels check in favour of the re-fetched timeline events.
