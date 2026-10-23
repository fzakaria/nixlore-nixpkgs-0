From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.tuxedo-drivers: build failure
Date: Fri, 23 Oct 2026 09:18:12 +0000
Message-ID: <576266.c6361635972@nixpkgs.nixlore.dev>
In-Reply-To: <576266@nixpkgs.nixlore.dev>
References: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6361635972
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, after a minute or two of sustained load, every core drops to about 610 MHz (apparently the CPU's minimum) and does not recover to normal speeds even after the load ends, until rebooting. I do not see anything in the journal relating to the clock drop.

I am debugging this further at the moment and there is definitely a bug in tuxedo-drivers 4.25.0 that seems unrelated to 7.3, since I can reproduce it under 7.2.10 too. It causes `PROCHOT` and thus throttles the CPU. Will update once I know the exact cause.
