From: "LarsArtmann" <LarsArtmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?parsedmarc_module:_systemd_unit_has_no_Restart_policy_=E2=80=94?= =?utf-8?q?_poller_stays_failed_after_a_transient_boot_race?=
Date: Wed, 16 Sep 2026 05:45:56 +0000
Message-ID: <563777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563777
X-GitHub-Login: LarsArtmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Metadata

* observed in: NixOS VM test, x86_64-linux
* nixpkgs commit: eaad089433ca2bb662274377d33df3d0d51ef28b (module unchanged on master as of 2026-09-16)
* parsedmarc 11.0.1, Python 3.14.7

## Problem

The `parsedmarc` NixOS module ships a systemd unit with no `Restart` policy, so the long-running IMAP poller stays dead after any transient startup failure:

```
nixos/modules/services/monitoring/parsedmarc.nix — `grep -c Restart` → 0
(pinned at nixpkgs eaad0894, still 0 on master as of 2026-09-16)
```

The unit is `wantedBy = [ "multi-user.target" ]` and `Type = "simple"`, parsedmarc polls IMAP forever, yet one lost race at boot — IMAP server not up yet, TLS cert not rendered yet — makes the process exit (we observed exit 255 in a NixOS VM test) and the unit sits in `failed` until someone restarts it by hand.

Sibling modules in the same tree already default to self-healing (`amazon-cloudwatch-agent.nix`, `beszel-agent.nix`, `collectd.nix` all set `Restart = "on-failure"`).

## Impact

A monitoring daemon whose job is "poll forever" silently stops forever on the first transient race. In our VM test we had to add `Restart = "on-failure"` in a fixture just to keep the test deterministic through a dovecot TLS boot race.

## Fix

```nix
# systemd.services.parsedmarc.serviceConfig
Restart = lib.mkDefault "on-failure";
```

`mkDefault` keeps it overridable for users who want the current stay-failed behavior.

Versions: nixpkgs eaad089433ca2bb662274377d33df3d0d51ef28b, parsedmarc 11.0.1, Python 3.14.7.

💘 Generated with Crush

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563777
