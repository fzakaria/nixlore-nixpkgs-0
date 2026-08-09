From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nsswitch: Resolution of MDNS/LLMNR domain names often returns invalid addresses
Date: Sun, 09 Aug 2026 23:09:42 +0000
Message-ID: <550640.c5234328618@nixpkgs.nixlore.dev>
In-Reply-To: <550640@nixpkgs.nixlore.dev>
References: <550640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550640#issuecomment-5234328618
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is my-cute-box.local dual stack or is it v6-only

neither, it is just v4. our ISP sadly does not offer IPv6 service and as far as I'm aware, our router has all IPv6 features disabled. so my-cute-box gets a LAN IPv4 via DHCP (192.168.1.123) and it also assigns itself a link-local IPv6. same with the box where I'm running ssh. both are running 26.05 with no weird stuff as far as I can remember, the only relevant options that come to mind is `services.resolved.enable` and `networking.networkmanager.enable`. with `resolved query` I can confirm that sometimes resolved returns the IPv4 and sometimes it returns the LL IPv6, which seems ordinary to me. I'm curious why your setup never returns the IPv6... systemd-resolved races both methods, so it could be some scheduling thing that causes v4 to always win for you perhaps?
