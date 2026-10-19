From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager/iwd: Wi-Fi with iwd backend not working after boot, requires manual restart of iwd+NetworkManager
Date: Mon, 19 Oct 2026 12:13:13 +0000
Message-ID: <551427.c6266928296@nixpkgs.nixlore.dev>
In-Reply-To: <551427@nixpkgs.nixlore.dev>
References: <551427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551427#issuecomment-6266928296
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit the same failure on iwd 3.12 (Intel AX210, iwlmvm) and traced the cause in iwd.

With `DriverQuirks.DefaultInterface`, iwd can set up the wiphy before mac80211 creates the default interface. The interface dump is empty, so iwd logs `No default interface for wiphy N` and waits for a `NEW_INTERFACE` event. In the same step, iwd creates its own P2P device. The `NEW_INTERFACE` event for that P2P device arrives first and ends the wait, so setup finishes without a station. The driver's `wlan0` event arrives next and iwd ignores it. iwmon shows this order.

I sent a patch upstream that creates the P2P device only after the default interface exists:
https://lore.kernel.org/iwd/20261019120718.159767-1-johnrichardrinehart@gmail.com/

With the patch, I reproduced the race (driver reload under rtnl_lock contention), and iwd still set up the station and connected. Unpatched 3.12 stayed stuck in the same test.

The `after`/`wants` ordering on the interface's device unit also avoids the boot case. I use both.
