From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: Fix timers resulting in old unit running
Date: Mon, 23 Nov 2026 14:19:23 +0000
Message-ID: <525813.c7103822805@nixpkgs.nixlore.dev>
In-Reply-To: <525813@nixpkgs.nixlore.dev>
References: <525813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525813#issuecomment-7103822805
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A data point: the same failure through socket activation, with no timer involved (`switch-to-configuration-ng` from nixos-unstable 2786a2a, systemd 262).

A switch changed only `postgresql.service`. An unchanged dependent, `nixbot.service` (`Requires=postgresql.target`, `TriggeredBy=nixbot.socket`), was stopped by propagation, but its socket kept listening. It got a start job 0.6 s after postgres had stopped and pulled postgres up from the old unit definition, 8.5 s before `daemon-reload`:

```
40.681  Stopped PostgreSQL Server.
41.308  Starting PostgreSQL Server...        old unit definition
41.745  Starting nixbot CI service...
49.851  Reload requested from client PID ... ('.switch-to-conf')
50.97+  start phase, no "Starting PostgreSQL": already active
```

Postgres then ran the old config with a fresh `ActiveEnterTimestamp` and `NeedDaemonReload=no`, and the switch reported success.

Unlike the timer case, the stop job is not cancelled: it completes and the unit is started again afterwards. Reading the diff, this PR covers it, because the unit is in both `units_to_stop` and `units_to_start`. I have not run it.

*Prepared with an AI assistant (Claude); the logs are from my machine.*
