From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Sat, 03 Oct 2026 21:39:39 +0000
Message-ID: <534652.rc4174971513@nixpkgs.nixlore.dev>
In-Reply-To: <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r4174971513
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/stale-conflict.ts b/ci/github-script/stale-conflict.ts
> @@ -0,0 +1,228 @@
> [...]
> +  const conflict_since = labelPresentSince(events, MERGE_CONFLICT_LABEL)
> +  const nudge_since = labelPresentSince(events, NUDGE_LABEL)
> +
> +  // A nudge that predates the current conflict tells us nothing about this
> +  // episode, so drop it and let the next run start over from the conflict label.
> +  if (nudge_since && (!conflict_since || nudge_since < conflict_since)) {
> +    await setLabel(NUDGE_LABEL, false)
> +    return log('stale-conflict', 'cleared nudge from earlier conflict', true)

Why do an early return if we can just set `nudge_since` to `null` and continue execution? It is at the very start of the function, so it is basically the same as it would be on the next run
