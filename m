From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: surface auto-merge blockers in the bot's checklist
Date: Wed, 17 Jun 2026 11:32:07 +0000
Message-ID: <513224.c4729447803@nixpkgs.nixlore.dev>
In-Reply-To: <513224@nixpkgs.nixlore.dev>
References: <513224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513224#issuecomment-4729447803
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR trades silent failure for a checklist item that says "Auto Merge won't fire because X" — same kind of leak (bot peeks at GitHub state) but converted into transparent feedback. 

> — they read state GitHub already exposes (`no PR failures` commit status + `listReviews`) and explain why a merge won't fire.

I'm still not fully convinced, but I'm coming around to the idea.

The primary reason we use enable-auto-merge as a merge strategy to begin with, is to allow for cases where CI has not yet finished.

I can see your argument for clearer reporting in the "enabling auto-merge would do nothing, because CI has already failed" scenario, but I wonder if the inconsistency would make the common case of "enable auto-merge while CI is still running" -> "CI later fails" more confusing than it already is?

Maybe the ideal would be a system where:
- If CI is unfinished, the "enable auto merge" message explains that GitHub should merge when CI completes, unless CI fails
- If CI has already failed, the "enable auto merge" message instead explains "nothing will happen until CI is re-run and passes"
  - In this scenario, it's also possible we don't want to enable auto-merge at all; if fixing CI requires another push (which is likely), we'll need a fresh "nixpkgs-merge-bot merge" comment anyway.

?
