From: "MOZGIII" <MOZGIII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel 6.18.3: MT7925 WiFi driver missing (regression from 6.18.2)
Date: Wed, 04 Mar 2026 09:03:12 +0000
Message-ID: <477924.c3996186147@nixpkgs.nixlore.dev>
In-Reply-To: <477924@nixpkgs.nixlore.dev>
References: <477924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477924#issuecomment-3996186147
X-GitHub-Login: MOZGIII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great feedback! I've speculated this could also be caused by the Linux-only setup if you have the same nature of scenario - firmware loaded and survives reboot, and the module can't adopt it on the next boot. There is an `disable_aspm` option in the `mt7925e` kmod that is supposed to disable it.
But still, if you have driver own error - it is printed *by the `mt7925e`* mod, so it wouldn't be possible that it isn't loaded if you see that message. That log line is from the `mt7925e` source code, so it simply wouldn't be compiled in to the kernel without that module. So this is why when you say you see `mt7925e xxxx:xx:xx.x: driver own failed` I know the module is loaded...

Btw, for me booting with `boot.kernelPackages = pkgs.linuxPackages_6_12;` also fixed the issue - but not with `boot.kernelPackages = pkgs.linuxPackages_6_18;`...
