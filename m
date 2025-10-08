From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: set system.autoUpgrade.dates default value to 04:44
Date: Wed, 08 Oct 2025 11:29:49 +0000
Message-ID: <449587.c3381087433@nixpkgs.nixlore.dev>
In-Reply-To: <449587@nixpkgs.nixlore.dev>
References: <449587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449587#issuecomment-3381087433
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if 04:40 is still fine on your opinion, why changing that for everyone then instead of just changing it in your config?

1. No one should care about a measly 4 minute increase, especially when it is intended to run when no one cares.
2. I do not want to bloat my tree with such a trivial and negligible declaration.
3. This is the `default` value. Serious setups surely override this value anyway.

> Do we actually have a collision with 04:40? Tho I'd argue that collision fixes on OS upgrade level might be something up to the user to fix (depending on other settings we even reboot the system), which might interrupt "near by" timers.

Without any sophisticated algorithm that considers all active schedules and moves them around to reduce collision, this is not generally solvable. Even if systemd implemented this, I suppose nearly no one would want this because most schedules are intended to run at the declared time.

The reality is that no sane user should bother with this, as evident by this value not having changed in over a decade. That is why I made the change.

On a side note, here is a nice article about fixing insignificant problems: https://notashelf.dev/posts/curse-of-knowing. Although in this case, I cared just enough to submit a PR.
