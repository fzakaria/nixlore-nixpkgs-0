From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/smartd: harden, add nixos tests
Date: Tue, 29 Sep 2026 22:14:26 +0000
Message-ID: <550343.r5359155081@nixpkgs.nixlore.dev>
In-Reply-To: <550343@nixpkgs.nixlore.dev>
References: <550343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550343#pullrequestreview-5359155081
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran all 7 subtests of `nixosTests.smartd` locally at 3589e37 (x86_64-linux), since ofborg skipped them ("No attempt"). notifyX11, notifyWall, notifyMail, notifySystembus, autoDetect, manuallyMonitored and saveState all pass.

Negative control for the ns fix: with only `ns.enable ||` removed from `notifyOpts`, notifySystembus times out. smartd starts and monitors the disks, but no notification is sent, so the test covers the fix. The bug only shows with wall disabled, and wall is on by default, which may be why it went unnoticed.

I ran into this myself: with only `notifications.systembus-notify` enabled, smartd.conf got no `-M exec`, so I currently write the directive by hand. I'll switch to the option once this lands.

I haven't looked into the hardening questions above. notifyMail uses a fake mailer with `PrivateTmp`/`ReadWritePaths` relaxed, so it doesn't cover the sendmail concern.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).
