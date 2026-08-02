From: "techchrism" <techchrism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: Rootless podman containers take upwards of a minute to start/restart when using quadlets
Date: Sun, 02 Aug 2026 02:05:38 +0000
Message-ID: <498524.c5154577879@nixpkgs.nixlore.dev>
In-Reply-To: <498524@nixpkgs.nixlore.dev>
References: <498524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498524#issuecomment-5154577879
X-GitHub-Login: techchrism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may belong in a separate discussion, but I encountered an issue after making the containers start faster by pulling in `network-online.target` - networking in *any* container on a podman network started failing.
I believe this is correlated with me using socket activation for a container but I'm not sure.
I'm leaving the comment here because I was tearing my hair out across two weekends trying to figure it out.

In my journald logs, I found a line that looked like:
```
pasta[2178]: Couldn't get any nameserver address
```
Further down the log, I saw DHCP log lines, leading me to suspect pasta required DHCP to be settled and "network-online.target" not waiting for that by default.

Here's the config change I made that fixed this:
```nix
networking.useDHCP = false;
networking.useNetworkd = true;
systemd.network.enable = true;
systemd.network.networks."10-wan" = {
  matchConfig.Name = "<interface name>";
  networkConfig.DHCP = "ipv4";
  linkConfig = {
    RequiredForOnline = "routable";
    RequiredFamilyForOnline = "ipv4";
  };
};
systemd.network.wait-online = {
  enable = true;
  anyInterface = false;
};
services.resolved.enable = true;
```
Waiting for a routable ipv4 address on my internet interface was seemingly not the default, so explicitly waiting for that state fixed pasta and my containers.
This problem was hidden when not activating `network-online.target` because the 90 second timeout gave plenty of time for DHCP to settle.
