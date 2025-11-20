From: "jimklimov" <jimklimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: configure the user and group nut should be built with
Date: Thu, 20 Nov 2025 23:32:24 +0000
Message-ID: <460445.c3560635928@nixpkgs.nixlore.dev>
In-Reply-To: <460445@nixpkgs.nixlore.dev>
References: <460445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460445#issuecomment-3560635928
X-GitHub-Login: jimklimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had a look and found that NixOS:
> ...uses upstream NUT udev rules with MODE="664", GROUP="nobody". (So the "nobody" group has read+write permissions and the rest of the world has read-only permissions.)
> ...runs the upsmon service as "nutmon".
> ...runs the remaining services as "root" (upsd=upsd -u root, upsdrv=upsdrvctl -u root start, ups-killpower=upsdrvctl shutdown)).
>
> I then assume that:
>
> upsmon works because all USB UPSes are world-readable (via NUT udev rules).
> the remaining services don't need the udev rules because they run as root.


=======


If you move forward with permissions later on, note that only NUT drivers talk to hardware so have anything to do with udev (or run as root to work around the hassle).
They might be seen with upsdrvctl, or systemd units that wrap drivers as units, on some systems.

As noted before, upsmon needs to begin as root to be able to shut the system down. It can run the main loop in delevated process, as whoever it is told to be.

upsd only does networking, and talks to drivers via their socket files (chgrp'ed as RUN_AS_GROUP setting in ups.conf), so has little use and no need to run as root.

See also https://networkupstools.org/docs/man/nut.html#_user_group_accounts
