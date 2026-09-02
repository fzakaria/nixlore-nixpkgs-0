From: "FrameAutomata" <FrameAutomata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: allow AF_UNIX when log.file=="syslog"
Date: Wed, 02 Sep 2026 14:30:13 +0000
Message-ID: <532141.r5091011128@nixpkgs.nixlore.dev>
In-Reply-To: <532141@nixpkgs.nixlore.dev>
References: <532141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532141#pullrequestreview-5091011128
X-GitHub-Login: FrameAutomata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux by running `nixosTests.adguardhome` twice: once from this PR's head, and once from a worktree with 6ac56136e (the module change) reverted but 8c75f138f (the test) kept, to check the new test can actually fail.

**With the fix:** all seven subtests pass; "Logging to syslog test" completes in ~12 s (`Started AdGuard Home` at 10.5 s on the `syslogConf` node, no errors).

**Without it**, same node:
```
AdGuardHome[1159]: [fatal] cannot initialize syslog: Unix syslog delivery error
systemd[1]: adguardhome.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: adguardhome.service: Scheduled restart job, restart counter is at 1.
```
So the test is a real regression guard, and the mechanism checks out from source: AdGuard's `internal/home/log.go` returns an error on syslog init (no fallback), Go's `log/syslog` dials `/dev/log` over `unixgram`/`unix`, and #487773 introduced `RestrictAddressFamilies` without `AF_UNIX`. The `cfg.settings.log.file or "" == "syslog"` condition parses as intended — checked the absent-attr and non-syslog cases too.

One non-blocking observation on the test: the unit has `Restart = "always"` / `RestartSec = 10`, and the driver's `wait_for_unit` polls once a second for `ActiveState == "failed"`. Between crashes the unit sits in `activating (auto-restart)`, so the momentary `failed` state is essentially never observed — in my no-fix run the driver timed out at 900.11 s after 87 crash cycles, so a reintroduced regression would fail CI at the 900 s timeout rather than in ~10 s. If you want the negative case to trip immediately, `systemd.services.adguardhome.serviceConfig.Restart = lib.mkForce "no";` on the `syslogConf` node would do it. Fine to leave as-is.

Both hunks' context lines exist on `release-26.05`, so this should backport cleanly — +1 for `backport release-26.05`, since it's a regression on the current stable.

*Disclosure per the Nixpkgs automation/AI policy: this review was drafted with Claude Code (Claude Opus 5); the test runs, revert, and source checks were executed and reviewed by me before posting.*

Reviewed-by: FrameAutomata <FrameAutomata@users.noreply.github.com>
