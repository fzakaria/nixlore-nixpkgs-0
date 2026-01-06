From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualization/ec2: add IPv6 IMDS fetch capability
Date: Tue, 06 Jan 2026 13:35:06 +0000
Message-ID: <476897.c3714722868@nixpkgs.nixlore.dev>
In-Reply-To: <476897@nixpkgs.nixlore.dev>
References: <476897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476897#issuecomment-3714722868
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is particularly painful since in AWS since 2023, using public IPv4 addresses cost $0.005/hr ($3.65/mo) where public IPv6 addresses currently are free.

This is not true.  Even on ivp6 only subnets IMDS is still available over IPv4 link-local address. Both dhcpcd and systemd-networkd will assign a link-local ipv4 address automatically when no DHCPv4 lease is handed out.

Also note that some instance types (like t2 or any instance without Nitro) do not support IMDS over ipv6 and you need to also explicitly opt in to it.

This is why I was thinking of waiting for link-local ipv4 to be part of reaching `network-online.target`.  But I guess that gives other problems as now `network-online.target` isn't waiting for the actual address to be added lol.

So I'm also fine with this solution.
