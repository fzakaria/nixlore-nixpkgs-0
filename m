From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: surface auto-merge blockers in the bot's checklist
Date: Sat, 09 May 2026 12:36:24 +0000
Message-ID: <513224.c4412534840@nixpkgs.nixlore.dev>
In-Reply-To: <513224@nixpkgs.nixlore.dev>
References: <513224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513224#issuecomment-4412534840
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair point on the boundary — the existing checklist is mostly Nixpkgs-domain (maintainer of the package, by-name, draft state, who opened the PR). The one bit that's pure GitHub-rulesets today is the head-SHA freshness filter on the approvals check, which mirrors GitHub's auto-dismiss-on-push. That's a narrow precedent, not a wide-open door — I'll concede that much.

But I still think the trade is worth it, for two reasons:

**Status quo is its own leaky abstraction.** Today's flow:

1. Maintainer comments `@NixOS/nixpkgs-merge-bot merge`
2. Bot replies `:heavy_check_mark: Enabled Auto Merge`
3. Auto Merge silently does nothing (CI failing or a committer requested changes)
4. Maintainer assumes the merge is in progress until they notice it isn't

That misleading `:heavy_check_mark: enabled` reply _is_ a leak we ship today. The PR trades silent failure for a checklist item that says "Auto Merge won't fire because X" — same kind of leak (bot peeks at GitHub state) but converted into transparent feedback. #511852 is the concrete case that motivated this.

**The new checks are read-only.** They don't _enforce_ anything GitHub isn't already enforcing — they read state GitHub already exposes (`no PR failures` commit status + `listReviews`) and explain why a merge won't fire. GitHub remains the source of truth; the bot is just the messenger.

Complexity cost is small after the latest refactor: both reads piggyback on data the bot already pulls, `events` is gone from `runChecklist`, and the committer-changes-requested logic is ~10 lines.
