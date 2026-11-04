From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: remove "has failed backport" labels if another backport succeeds
Date: Wed, 04 Nov 2026 00:07:18 +0000
Message-ID: <582819.c6618756586@nixpkgs.nixlore.dev>
In-Reply-To: <582819@nixpkgs.nixlore.dev>
References: <582819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582819#issuecomment-6618756586
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only skimmed this, but will this remove the failed backport label when I request a backport to 26.05 and 26.11 (well, after branchoff), and the 26.05 backport fails but the 26.11 doesn't?

No, I don't think it'll remove the "failed backport" label, at least as I read the code. `was_successful` from korthout/backport-action is only true when no target failed. (Search for `!anyTargetFailed` in `createOutput`). Targets that already have a backport PR or already contain the changes are skipped and don't count either way.

So with 26.05 failing and 26.11 succeeding, the failed backport label is added; every later run retries 26.05, and the label is only removed once a run has no failed target, i.e. 26.05 has _actually_ been backported by the bot.
