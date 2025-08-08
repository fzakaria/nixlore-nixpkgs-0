From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoclue2: occasional null pointer dereference
Date: Fri, 08 Aug 2025 13:14:32 +0000
Message-ID: <431553.c3167872323@nixpkgs.nixlore.dev>
In-Reply-To: <431553@nixpkgs.nixlore.dev>
References: <431553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431553#issuecomment-3167872323
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Geoclue automatically restarts after the first failure and I haven't ever noticed it failing more than once at a time. I say about 10% of the time because it's about 10% of nixos-rebuild switches that report that geoclue has crashed.

So it's autorestarted with another 10% chance of crash on top, and you do not have enough statistics for pinning down 1% data events, I see. (It might be it literally never crashes the second time, which would be interesting, but would need a careful effort to establish)

Manually asking to restart it at randome moments without rebuilding anything could give some more data if we were trying to collect statistics / establish the fastest possible test of the bug still being there.

> I'm relatively sure this is a bug due to a weird interaction with my LTE modem.

That could be checkable by 1. figuring out how many scripted arbitrary service restarts (no rebuilds) in a row reliably trigger at least five crashes, 2. unplugging the modem for half an hour and running the same test.

It is not a priori impossible that there is some subtle upstream recommendation about what to do with the corresponding hardware-abstraction library (that we missed)…

> There's just a bug in Cosmic DE that's easily bypassed by running geoclue.

But it doesn't sound that asking you to check annoying-to-check things about this crash is a good use of anyone's time, until someone with the hope to use geoclue2 as anything but dependency-shaped-hole-plugger shows up. Post your LTE modem model maybe, for serchability sake / so that the other person can compare the stack trace.
