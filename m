From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Sun, 31 Aug 2025 06:24:56 +0000
Message-ID: <438765.c3239816312@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3239816312
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch mentioned in https://github.com/NixOS/nixpkgs/pull/437536#issuecomment-3228522523 (https://lore.kernel.org/all/20250821105806.1453833-1-wangzijie1@honor.com/T/#u) does seem to fix the problem, at least for Linux 6.16.4 (`linuxPackages_latest`), and according to that mailing list thread it should work on 6.12 too. (Confirmed by applying it with `boot.kernelPatches = [{ name = "..."; patch = path/to/that/patch; }];`: that's one possible workaround if this issue blocks you from updating NixOS, but building the kernel takes a while, particularly on a lower-core-count machine...)

It looks like the failing code in tailscale is "real" code, not just tests (code for listing ports in use [deliberately](https://github.com/tailscale/tailscale/blob/3b68d607be1e3069e9ddbd99d85966e4f059c237/portlist/portlist_linux.go#L35) opens /proc/net/tcp (and others) once and [seeks](https://github.com/tailscale/tailscale/blob/3b68d607be1e3069e9ddbd99d85966e4f059c237/portlist/portlist_linux.go#L115) to the beginning to re-read it). This probably breaks [viewing services in the tailscale admin console](https://tailscale.com/kb/1100/services) (there's code in the tailscale client using the broken portlist code that looks like it uploads in-used ports to the control server), but I have that disabled for my tailnet so I'm not 100% sure. It might not break anything else (I didn't spot anything but I didn't look all that closely).

Not sure how long it's likely to take for that patch to show up in a linux-stable kernel...
