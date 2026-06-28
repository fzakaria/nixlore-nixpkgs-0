From: "x7c2d" <x7c2d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modemmanager: new systemd-networkd integration
Date: Sun, 28 Jun 2026 19:36:13 +0000
Message-ID: <516073.c4827173071@nixpkgs.nixlore.dev>
In-Reply-To: <516073@nixpkgs.nixlore.dev>
References: <516073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516073#issuecomment-4827173071
X-GitHub-Login: x7c2d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm glad to hear of someone else making use of the systemd-networkd -> ModemManager integration.

BTW if you want the `40-wwan` connection to be a "backup" (e.g. if not on ethernet or wifi) then you can set `mobileNetworkConfig.RouteMetric` to some number above 1024 (the kernel's default is 1024) to make other connections preferred. 

> We have to set APN for automatic connection though "internet" might not be semantically correct.

The correct APN (Access Point Name) depends on your mobile network operator. Hopefully they would have details of this and other settings somewhere on their website.

> Not sure if systemd-networkd will support using default apn acquired from modem's bearer so we will be free of specifing APN. 

I don't believe that is possible, at least with the current systemd-networkd implementation.
 
> For now, i would suggest make networking.modemmanager.apn a `nullor string` option.

This PR currently has a narrow focus on making ModemManager work with systemd-networkd, specifically that entails:

- starting the ModemManager service up automatically (when enabled)
- making ModemManager shutdown/restart without taking 90 seconds
- adding a polkit rule to allow systemd-networkd to communicate with ModemManager
