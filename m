From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: don't restart systemd-bless-boot.service on switch
Date: Thu, 10 Sep 2026 09:16:12 +0000
Message-ID: <561855.c5616165768@nixpkgs.nixlore.dev>
In-Reply-To: <561855@nixpkgs.nixlore.dev>
References: <561855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561855#issuecomment-5616165768
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with #558850 applied on top, as promised above.

I applied that PR's diff with `gh pr diff 558850 | git apply --3way` rather than cherry-picking its commits, so the result reflects the combined state regardless of how that branch is structured. Both files applied cleanly, and the two changes touch disjoint files.

All six `systemd-boot` tests covering boot counting, garbage collection, and switching pass with both changes applied:

- `bootCounting`
- `garbageCollectEntryWithBootCounting` (added by #558850)
- `garbage-collect-entry`
- `defaultEntryWithBootCounting`
- `bootCountingSpecialisation`
- `switch-test`

The `bootCounting` log contains two lines reading `systemd-bless-boot.service: Job systemd-bless-boot.service/start failed with result 'dependency'`. Those come from the test's own `failing.service`, which deliberately keeps `boot-complete.target` from being reached. The result there is `dependency` rather than `exit-code`, so it is the rollback path the test exercises on purpose, not the failure this PR fixes.

P.S. Sorry for targeting `master`; this is my first change under `nixos/`.
