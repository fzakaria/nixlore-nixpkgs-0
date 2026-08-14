From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: add dbus config for avahi
Date: Fri, 14 Aug 2026 17:30:10 +0000
Message-ID: <548066.c5296283569@nixpkgs.nixlore.dev>
In-Reply-To: <548066@nixpkgs.nixlore.dev>
References: <548066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548066#issuecomment-5296283569
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding a static user has it's downsides. I remember `DynamicUser` automatically enables some other restrictions on the service that we'd remove with this change. Can you compare the output of
> 
> ```
> systemd-analyze security snapserver
> ```
> 
> before and after this patch?
> 
> I feel like a cleaner fix would be to create a dedicated dbus policy with bound to an `avahi-snapserver` group and attach that to the snapserver service via `SupplementaryGroups`.

Thank you for the massive hint, I wouldn’t have known this.
The dbus config is adopted from their [official config](https://github.com/avahi/avahi/blob/master/avahi-daemon/avahi-dbus.conf.in) and I only add `SupplementaryGroups` to the service.
