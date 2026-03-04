From: "MOZGIII" <MOZGIII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel 6.18.3: MT7925 WiFi driver missing (regression from 6.18.2)
Date: Wed, 04 Mar 2026 08:30:58 +0000
Message-ID: <477924.c3996038882@nixpkgs.nixlore.dev>
In-Reply-To: <477924@nixpkgs.nixlore.dev>
References: <477924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477924#issuecomment-3996038882
X-GitHub-Login: MOZGIII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two possible options:
1. Yours is a different issue, actually having no kernel module loaded. Why would your system not have module is quite interesting, but you can actually have it from nixpkgs without a kernel build by adding `linux-firmware` package to `hardware.firmware` nixos config option. `linux-firmware` is where `mt7925e` lives.
2. Coincidence; if you fully power-cycled the system the `driver own failed` would also be gone as the device gets out of the limbo-power-saving mode Windows puts it in.

The root cause of the issue is that the module can't "adopt" (or `own`) the device by uploading the firmware into it; why? cause Windows already did so, but in a way that keeps the firmware loaded even after shutdown/reboot. So when Linux boots it tries to load firmware but it's already loaded from the previous Windows boot and this state survives reboots. We make it go away and not survive reboots by politely asking Windows *driver* to stop doing so (`Disable` the `Power Saving`). Windows used to have OS-level controls for this, but now it seems to have gone, but we can still ask he driver itself to do it.

In my case, the reboot survival was quite persistent, and I'm on a laptop, so power-cycling would require taking the battery out - which didn't want to do, so I figured where the issue was for good rather than power-cycle it every time. So, even if the situation is the same - your mileage may vary, as the power-cycling might be a more acceptable option.
