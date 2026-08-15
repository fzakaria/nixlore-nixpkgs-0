From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coursier: fix update script, restrict platforms, misc cleanup
Date: Sat, 15 Aug 2026 02:43:04 +0000
Message-ID: <552784.c5300136905@nixpkgs.nixlore.dev>
In-Reply-To: <552784@nixpkgs.nixlore.dev>
References: <552784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552784#issuecomment-5300136905
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-darwin `jj-pre-push` failure above is unrelated to this change:

- `jj-pre-push` only rebuilds here because `pre-commit` supports coursier as a hook language (`jj-pre-push` → `pre-commit` → `coursier`); nothing in its build executes coursier.
- The failure is in its own completion generation — `$out/bin/jj-pre-push --show-completion …` producing empty output in `postInstall` — and the identical change builds it fine on x86_64-linux (first review above).
- Hydra's last finished aarch64-darwin build of `jj-pre-push` predates 0.5.1, so there is no green darwin signal for the current version to regress from.

Related: the reworked update script also prevents the failure mode behind #380579 (a milestone bump to `2.1.25-M26`) — it filters to plain `X.Y.Z` releases — so that PR can be closed once this lands.

Drafted with assistance from Claude Code (Claude Fable 5), per the automation/AI policy.
