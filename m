From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: dont stop trying to start
Date: Tue, 01 Sep 2026 10:12:22 +0000
Message-ID: <558477.c5492392581@nixpkgs.nixlore.dev>
In-Reply-To: <558477@nixpkgs.nixlore.dev>
References: <558477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558477#issuecomment-5492392581
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewed by reading `nixos/modules/services/home-automation/home-assistant.nix`; not built, since this is a one-line systemd setting.

  The motivation is clear and I agree with it. But I don't think this change achieves it on its own.

  The "stops trying after 5 attempts" you describe is the systemd start rate limit — `StartLimitBurst=5` within `StartLimitIntervalSec=10s`, both at their
  defaults here, since the module sets neither. From `systemd.unit(5)`:

  > These configuration options are particularly useful in conjunction with the service setting `Restart=`; however, they apply to **all kinds of starts**
  (including manual), not just those triggered by the `Restart=` logic.

  So `Restart=always` doesn't lift that ceiling: the unit will still hit `start-limit-hit` after 5 restarts inside 10 seconds and stop. In the disk-space
  scenario you describe — where every start fails immediately — `always` and `on-failure` behave the same way.

  question (non-blocking): the PR description names `RestartSteps = 4`, `RestartSec = "1s"` and `RestartMaxDelaySec = "15s"`, but none of them are in the
  diff. Those are the parts that would actually fix it: with exponential backoff up to 15s, five restarts no longer fit inside the 10s window, so the limit
  is never reached. Were they left out on purpose, or is this the first of two commits?

  If the goal is "keep trying indefinitely", `StartLimitBurst = 0` (or `StartLimitIntervalSec = 0`) states it directly. The backoff approach is nicer though
  — it retries forever without spinning.

  Disclosure: this comment was drafted with LLM assistance (Claude, via Claude Code). I read the module and checked the systemd defaults and documentation
  myself; the reasoning above is mine.
