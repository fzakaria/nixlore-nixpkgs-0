From: "arthurrump" <arthurrump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.opentabletdriver: Stuck on "Connecting to OpenTabletDriver Daemon" after upgrade to 25.11
Date: Sat, 13 Dec 2025 16:56:02 +0000
Message-ID: <469340.c3649618946@nixpkgs.nixlore.dev>
In-Reply-To: <469340@nixpkgs.nixlore.dev>
References: <469340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469340#issuecomment-3649618946
X-GitHub-Login: arthurrump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From your previous error message looks like this is [OpenTabletDriver/OpenTabletDriver#4349](https://github.com/OpenTabletDriver/OpenTabletDriver/issues/4349) or [OpenTabletDriver/OpenTabletDriver#3804](https://github.com/OpenTabletDriver/OpenTabletDriver/issues/3804).
> 
> Can you try `rm /tmp/CoreFxPipe_OpenTabletDriver.Daemon` then `systemctl restart --user opentabletdriver`?

Yes, looks like that is indeed the issue for the second error message. I added `boot.tmp.cleanOnBoot = true;` (which I normally have enabled) to the minimal configuration and it started working again on 25.05. 

I then updated the config to 25.11 and after a live switch, OpenTabletDriver still works. After a reboot, however, I see the original problem. I copied over your VM configuration and can now reproduce it in a fresh VM (thanks for the tip btw! I never realised it was *that* easy).

The annoying thing is that the process that blocks the normal user service from starting is already gone by the time I can check the status, so `ps x | grep OpenTabletDriver` gives me nothing.
