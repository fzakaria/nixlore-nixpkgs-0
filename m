From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Mon, 23 Feb 2026 21:40:38 +0000
Message-ID: <493446.c3947479581@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3947479581
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is the solution suggested by me in the linked pull request. Those two lines of code apparently fixed the problems I had with this modem.

You wrote "I found this to be very inconsistent. Right now the computer freezes for a while instead of suspending". Can you explain exactly what happens?
Does it seem to freeze for up to a minute and then go into suspend mode? The command `systemctl stop ModemManager` can take a while (in my experiments, up to a minute; but it can also be almost instantaneous) before the service is stopped; maybe this what causes this hang.

Let's do a simple debug. Can you comment out those two lines from your config, then run manually `systemctl stop ModemManager` (I would measure and report the time it takes), and only then suspend? Does suspending after ModemManager is stopped still cause the computer to hang?
