From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Fri, 26 Jun 2026 09:50:32 +0000
Message-ID: <534652.rc3480556203@nixpkgs.nixlore.dev>
In-Reply-To: <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r3480556203
X-GitHub-Login: MattSturgeon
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

We allow `context.payload.pull_request` even if `item.pull_request` is missing; will `item` still have other relevant fields (`labels`, `draft`, etc) in that scenario or do we need a normalization step here?
