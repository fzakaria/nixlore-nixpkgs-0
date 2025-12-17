From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.opentabletdriver: Stuck on "Connecting to OpenTabletDriver Daemon" after upgrade to 25.11
Date: Wed, 17 Dec 2025 16:47:16 +0000
Message-ID: <469340.c3666225589@nixpkgs.nixlore.dev>
In-Reply-To: <469340@nixpkgs.nixlore.dev>
References: <469340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469340#issuecomment-3666225589
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report! I assume you're using GNOME too, right?

I'm still trying to find out why did it break, I'm 75% confident it is caused by GNOME 49, as most of the commits between a working and a broken state include gnome package bumps.
While trying to narrow down the issue, I tried to make the repetative process of logging in to GNOME, opening a terminal and checking `systemctl status --user opentabletdriver` simpler by enabling [automatic login](https://wiki.nixos.org/wiki/GNOME#Automatic_login).
Surprisingly auto login got rid of the open tablet driver issue, so I lost a few hours of building+testing.

As weird as it sounds, enabling auto login *is* a workaround for this issue.
