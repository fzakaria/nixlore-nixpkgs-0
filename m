From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.tuxedo-drivers: build failure
Date: Thu, 22 Oct 2026 10:41:19 +0000
Message-ID: <576266.c6338777309@nixpkgs.nixlore.dev>
In-Reply-To: <576266@nixpkgs.nixlore.dev>
References: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6338777309
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested a similar override on an InfinityBook Pro AMD Gen10 with Linux 7.3 (02c087f). My variant removes ` $(MAKEFLAGS)` from the Makefile and sets `DEPMOD=true`.

However, after a minute or two of sustained load, every core drops to about 610 MHz (apparently the CPU's minimum) and does not recover to normal speeds even after the load ends, until rebooting. I do not see anything in the journal relating to the clock drop.

I never had this issue on Linux 7.2.10 with tuxedo-drivers 4.20.1 or any other previous versions, so this seems to be either a Linux 7.3 or tuxedo-drivers 4.25.0 bug, potentially specific to this hardware. I have reported it upstream here (and reverted to Linux 7.2.10 with tuxedo-drivers 4.20.1 for now): https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers/-/work_items/405
