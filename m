From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: Add iplvan support
Date: Tue, 24 Feb 2026 16:53:14 +0000
Message-ID: <493244.c3953432423@nixpkgs.nixlore.dev>
In-Reply-To: <493244@nixpkgs.nixlore.dev>
References: <493244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493244#issuecomment-3953432423
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes look good but the tests are still broken, I'm not sure if they even make sense...
Isn't the point of an IPVLAN to share the underlying (physical) interface to multiples containers/VMs, each with its own IP address?

I think you need to get rid of the router and DHCP (this likely doesn't work as they share the same MAC address); create a pair of interfaces; assign manual addresses and test connectivity between virtual interfaces and with the host.
