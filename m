From: "mariaa144" <mariaa144@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] charge-lnd: 0.3.1 -> 0.3.2
Date: Sun, 22 Nov 2026 21:49:26 +0000
Message-ID: <591318.r6014710412@nixpkgs.nixlore.dev>
In-Reply-To: <591318@nixpkgs.nixlore.dev>
References: <591318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591318#pullrequestreview-6014710412
X-GitHub-Login: mariaa144
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Backport LGTM — verified before approving:

- The diff is identical to the already-merged master PR (#589960): just the version and `src.hash` bump. It is also the only divergence between `release-26.05` and `master` for this package, so nothing else needs carrying over.
- v0.3.2 is bugfix-only upstream, and the PR description matches the actual commits: the configparser `getbool` fix (the old `bool()` coercion made strings like `false` parse as true), the `is_defined(chp.disabled)` guard so strategy errors can't disable active channels, and `strategy_onchain_fee` returning `strategy_ignore` instead of `None` fields.
- Tested on x86_64-linux against `release-26.05` + this PR: builds, install check passes, and `charge-lnd --version` reports 0.3.2.

Heads-up for 26.05 users: 0.3.2 also stops querying the `feeReport` RPC (fees are read from `chan_info` instead) — a performance improvement for Postgres-backed lnd nodes.

Reviewed-by: mariaa144 <mariaa144@users.noreply.github.com>
