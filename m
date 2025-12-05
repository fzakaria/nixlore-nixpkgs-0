From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zigbee2mqtt: allow using mDNS for adapters
Date: Fri, 05 Dec 2025 21:20:22 +0000
Message-ID: <468218.c3618639778@nixpkgs.nixlore.dev>
In-Reply-To: <468218@nixpkgs.nixlore.dev>
References: <468218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468218#issuecomment-3618639778
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, me too. As far as I understand, the netlink API is an alternative to ioctl for sockets. So possibly nodejs uses this 'more modern' way of interacting with sockets. I guess the nodejs runtime might be doing something to the sockets when they are created (configuration might already require netlink, I'm assuming). I'm really not 100% sure, but it was consistently failing before and this seems to help on my side.

For reference, this is what I did in my config, and that worked well for me: https://github.com/Mindavi/nixos-configuration/blob/6472097a2208c14b2d68a7f8c23e378945a723cb/machines/aqua/modules/zigbee2mqtt.nix#L73-L77. There's also some more hacks/workarounds, not sure if they are still needed, I think zigbee2mqtt got a bit better with their error codes and retries. But unrelated to this.

FYI, some time ago I dove into the underlying libraries from zigbee2mqtt but really nothing strange is happening there. It all seems quite 'standard' for whatever that's worth. I don't see any explicit references to AF_NETLINK in the JavaScript, so I'm relatively sure it's something inside nodejs ultimately doing those calls.

TL;DR: I feel confused too, but it does work for me.
