From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.opentabletdriver: Stuck on "Connecting to OpenTabletDriver Daemon" after upgrade to 25.11
Date: Thu, 18 Dec 2025 22:09:59 +0000
Message-ID: <469340.c3672461339@nixpkgs.nixlore.dev>
In-Reply-To: <469340@nixpkgs.nixlore.dev>
References: <469340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469340#issuecomment-3672461339
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've narrowed it down to a few potential commits that caused this issue during the GNOME 48.1 -> 49.rc transition (https://github.com/NixOS/nixpkgs/pull/440720).

To get a bad state, I checked out 5efb7209b78c then **cherry-picked** d515e4400a30 and 69bc1493bc2f. Running a VM with GNOME and OpenTabletDriver enabled and checking `systemctl status --user opentabletdriver` results in "OpenTabletDriver Daemon is already running", this is the problem.

To get a good state, I checked out 5efb7209b78c again then **reverted** 8fa1c6d44d07, bf0078925ea4, 23a2bfcf8a4b, c2a2645ab053 and acd46cf683dc. Running the same VM with repro steps, it results in OTD searching for all tablets (and since it's a VM with no USB passthrough, it doesn't find any) as expected.

This should be reproducible on a stock GNOME machine with `hardware.opentabletdriver.enable = true`, I stripped down many apps to make rebuilds faster at https://github.com/gepbird/configuration-469340/commit/3fcf6abfcf8156926734f89454bc80faba2faa09.

CC @NixOS/gnome, any idea why could those changes cause regression for apps that are seemingly unrelated to GNOME?
