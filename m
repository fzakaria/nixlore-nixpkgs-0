From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: dont stop trying to start
Date: Tue, 01 Sep 2026 12:15:25 +0000
Message-ID: <558477.c5493782753@nixpkgs.nixlore.dev>
In-Reply-To: <558477@nixpkgs.nixlore.dev>
References: <558477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558477#issuecomment-5493782753
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'd restore it — and I think the two concerns in this thread are
  compatible without `Restart=always`.

  `RestartSec`, `RestartSteps` and `RestartMaxDelaySec` are independent of the
  `Restart=` policy: they control the spacing between restarts whenever one
  happens. So `on-failure` plus backoff gives you the "keep trying" behaviour
  you're after, while leaving @dotlambda's point intact — a clean exit from
  the UI still won't be restarted.

  And the spacing is what actually solves the original problem: with the delay
  growing to 15s, five restarts no longer fit inside the default
  `StartLimitIntervalSec=10s` window, so `start-limit-hit` is never reached.
  `Restart=always` on its own doesn't change that ceiling at all.

  Disclosure: LLM assistance (Claude, via Claude Code) as before; the systemd
  behaviour above is from the manpages, which I read myself.
