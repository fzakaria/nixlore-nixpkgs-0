From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Sat, 03 Oct 2026 22:13:29 +0000
Message-ID: <534652.rc4175075190@nixpkgs.nixlore.dev>
In-Reply-To: <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r4175075190
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/stale-conflict.ts b/ci/github-script/stale-conflict.ts

I would post the nudge message even on non-stale PRs, because to get the `stale` label, you need to wait 180 days. I'd prefer to get notified about a merge conflict much much earlier. I'd even consider dropping `MERGE_CONFLICT_DAYS` to 14

There is also another issue: stale PRs will never be checked for conflicts again. So, for a PR that is stale and had merge conflicts that were somehow resolved (e.g., by reverting another PR that caused those conflicts), the bot would still post a nudge comment.
