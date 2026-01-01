From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: random moments where screen gets locked
Date: Thu, 01 Jan 2026 21:46:10 +0000
Message-ID: <430719.c3704139574@nixpkgs.nixlore.dev>
In-Reply-To: <430719@nixpkgs.nixlore.dev>
References: <430719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430719#issuecomment-3704139574
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you provide full logs from ~10 minutes before you encounter this random screen lock issue? Please also specify at what time (as per your logs) did the screen lock.

I replaced some addresses and stuff with placeholders but I hope that this is fine. So here it is (used `journalctl -e -n 50`):
```
Jan 01 22:17:34 laptop tailscaled[1681]: magicsock: disco: node [1+uRi] <node> now using <addr>:<port> mtu=1360 tx=884b524be2a8
Jan 01 22:17:51 laptop tailscaled[1681]: magicsock: home DERP changing from derp-4 [49ms] to derp-26 [47ms]
Jan 01 22:17:51 laptop tailscaled[1681]: magicsock: home is now derp-26 (nue)
Jan 01 22:17:51 laptop tailscaled[1681]: magicsock: adding connection to derp-26 for home-keep-alive
Jan 01 22:17:51 laptop tailscaled[1681]: magicsock: 2 active derp conns: derp-4=cr10m0s,wr10m0s derp-26=cr0s,wr0s
Jan 01 22:17:51 laptop tailscaled[1681]: derphttp.Client.Recv: connecting to derp-26 (nue)
Jan 01 22:17:51 laptop tailscaled[1681]: control: NetInfo: NetInfo{varies=false hairpin= ipv6=true ipv6os=true udp=true icmpv4=false derp=#26 portmap=U link="" firewallmode="ipt-default"}
Jan 01 22:17:51 laptop tailscaled[1681]: magicsock: derp-26 connected; connGen=1
Jan 01 22:17:51 laptop tailscaled[1681]: [RATELIMIT] format("health(warnable=%s): ok") (1 dropped)
Jan 01 22:17:51 laptop tailscaled[1681]: health(warnable=no-derp-connection): ok
Jan 01 22:18:06 laptop tailscaled[1681]: magicsock: closing connection to derp-4 (idle), age 10m35s
Jan 01 22:18:06 laptop tailscaled[1681]: magicsock: 1 active derp conns: derp-26=cr15s,wr15s
Jan 01 22:18:14 laptop tailscaled[1681]: control: NetInfo: NetInfo{varies=false hairpin= ipv6=true ipv6os=true udp=true icmpv4=false derp=#26 portmap=UC link="" firewallmode="ipt-default"}
Jan 01 22:19:34 laptop tailscaled[1681]: magicsock: disco: node [1+uRi] <whatever> now using [<addr>]:<port> mtu=1360 tx=12f0ecb6d22b
Jan 01 22:22:21 laptop systemd[1]: Starting Cleanup of Temporary Directories...
Jan 01 22:22:21 laptop systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
Jan 01 22:22:21 laptop systemd[1]: Finished Cleanup of Temporary Directories.
Jan 01 22:22:21 laptop systemd[1]: systemd-tmpfiles-clean.service: Consumed 35ms CPU time, 2.5M memory peak, 1.1M read from disk.
Jan 01 22:23:02 laptop tailscaled[1681]: magicsock: home DERP changing from <derp> [59ms] to <derp> [50ms]
Jan 01 22:23:02 laptop tailscaled[1681]: magicsock: home is now <derp> (fra)
Jan 01 22:23:02 laptop tailscaled[1681]: magicsock: adding connection to <derp> for home-keep-alive
Jan 01 22:23:02 laptop tailscaled[1681]: magicsock: 2 active derp conns: <derp>=cr0s,wr0s <derp>=<derps>
Jan 01 22:23:02 laptop tailscaled[1681]: derphttp.Client.Recv: connecting to <derp> (fra)
Jan 01 22:23:02 laptop tailscaled[1681]: control: NetInfo: NetInfo{varies=false hairpin= ipv6=true ipv6os=true udp=true icmpv4=false derp=#4 portmap=UC link="" firewallmode="ipt-default"}
Jan 01 22:23:02 laptop tailscaled[1681]: magicsock: <derp> connected; connGen=1
Jan 01 22:23:02 laptop tailscaled[1681]: health(warnable=no-derp-connection): ok
Jan 01 22:23:32 laptop tailscaled[1681]: magicsock: closing connection to <derp> (idle), age 5m41s
Jan 01 22:23:32 laptop tailscaled[1681]: magicsock: 1 active derp conns: <derp>=<derps>
Jan 01 22:25:03 laptop tailscaled[1681]: magicsock: adding connection to <derp> for [HNMKF]
Jan 01 22:25:03 laptop tailscaled[1681]: magicsock: 2 active derp conns: <derp>=<derps> <derp>=<derps>
Jan 01 22:25:03 laptop tailscaled[1681]: derphttp.Client.Recv: connecting to <derp> (nue)
Jan 01 22:25:04 laptop tailscaled[1681]: magicsock: <derp> connected; connGen=1
Jan 01 22:26:03 laptop tailscaled[1681]: magicsock: closing connection to <derp> (idle), age 1m0s
Jan 01 22:26:03 laptop tailscaled[1681]: magicsock: 1 active derp conns: <derp>=<derps>
Jan 01 22:26:52 laptop wpa_supplicant[1683]: wlp0s20f3: RSN: Group rekeying completed with <addr> [GTK=CCMP]
Jan 01 22:27:29 laptop unix_chkpwd[6144]: password check failed for user (tornax)
Jan 01 22:27:29 laptop cosmic-greeter[2001]: pam_unix(cosmic-greeter:auth): authentication failure; logname=tornax uid=1000 euid=1000 tty= ruser= rhost=  user=tornax
Jan 01 22:27:32 laptop .cosmic-greeter-wrapped[2001]: authentication error: Authentication failure
Jan 01 22:27:35 laptop cosmic-greeter[6146]: pam_unix(cosmic-greeter:account): setuid failed: Operation not permitted
```
I mistyped my password on purpose to get the `authentication error` to see where the lock screen appeared. In this case it's the line above the last line at the bottom.

The lines over the first line are basically the same as the whole block.
