From: "evlli" <evlli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: firmware updater can not update steam controller (2026)
Date: Sat, 09 May 2026 05:56:36 +0000
Message-ID: <518150.c4411646763@nixpkgs.nixlore.dev>
In-Reply-To: <518150@nixpkgs.nixlore.dev>
References: <518150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518150#issuecomment-4411646763
X-GitHub-Login: evlli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed the udev rules too, which wasn't a problem in my case because I already set udev rules that give my user the right permissions for different reasons.

Steam support sent me something helpful while I was sleeping though
> I saw similar symptoms for another user. You may be experiencing the same bug.
  The firmware update tool is failing to start due to missing library dependencies. In particular, it can't find libhidapi-hidraw and libhidapi-libusb.
  We will be releasing an update to correctly bundle these libraries alongside the firmware tool. Until then, if you'd like a workaround you can install those dependencies manually.
  If you try the workaround and it fixes the problem on your side, please let me know.

and that does the trick:

`programs.steam.extraPackages = with pkgs; [ hidapi ];

I've been able to update the device firmware now.

thanks @jakefwoods and `CG` from steam support <3
