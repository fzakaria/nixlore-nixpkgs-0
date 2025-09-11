From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3lock, i3status: enable separateDebugInfo (for symbols/sources in gdb)
Date: Thu, 11 Sep 2025 18:51:23 +0000
Message-ID: <440916.c3282241965@nixpkgs.nixlore.dev>
In-Reply-To: <440916@nixpkgs.nixlore.dev>
References: <440916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440916#issuecomment-3282241965
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Consider the impact on the cache if we were to for example enable debug outputs treewide. 

In fact, I would love to enable debug outputs treewide. I think the extra cache cost is well worth it.

> What I'm asking for is the motivation to enable debugging outputs on these two packages in particular

These are two packages I use and am familiar with, so I figured I would start somewhere and get some experience with enabling debug infos for packages before attempting a treewide switch. Maybe I was thinking too small…? :) 

Ultimately, I think we should have debug outputs treewide, but if that’s an unreachable goal for some reason, having debug outputs for 100% (or as much as possible) of the software I use would also be a nice improvement. 

Here’s a motivating example for debug symbols: Last weekend, I was at NixCon 2025 and on the first day, the talks were interrupted multiple times because — as I later learnt — OBS crashed, running on NixOS. I offered to help the A/V team with diagnosing this issue, and ended up enabling debug symbols to narrow down the reason for the crashes (it was nice that systemd collected the core dumps automatically, but without symbols, they aren’t of much use). Ultimately, andi figured out that an old OBS webkit plugin was still enabled and conflicted with a newer version. On Saturday, the talks went smoothly.

I think NixOS should recommend enabling `nixseparatedebuginfod` (which transparently makes symbols and sources available to gdb and other debuggers) and provide debug symbols for all packages. This would make debugging production issues much easier and match the level of debugging experience that other distributions like Debian, Fedora or Arch Linux already provide today.
