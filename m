From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/thermald: follow upstream as much as possible
Date: Fri, 13 Nov 2026 11:51:50 +0000
Message-ID: <587565.r5890421697@nixpkgs.nixlore.dev>
In-Reply-To: <587565@nixpkgs.nixlore.dev>
References: <587565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587565#pullrequestreview-5890421697
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think using the upstream unit makes more sense here, with us overriding certain bits. The upstream adds Type=dbus, Restart=on-failure, SuccessExitStatus=2 and ConditionVirtualization=no as well, which I think we should keep. Adding startLimitBurst and startLimitIntervalSec make sense to constrain the number of times a restart is triggered at all, else on failure the service is restarted forever if Restart=on-failure is set.

I've also suggested changing --no-daemon to --systemd to match upstream here.
