From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bird: start bird after network.target
Date: Fri, 17 Apr 2026 23:46:06 +0000
Message-ID: <510865.c4272001502@nixpkgs.nixlore.dev>
In-Reply-To: <510865@nixpkgs.nixlore.dev>
References: <510865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510865#issuecomment-4272001502
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`network.target` is also what is used in the bird2.service file within the repo of the project:

https://gitlab.nic.cz/labs/bird/-/blob/f0f859c26cf9670d5859e92b77772de22eebff68/distro/pkg/deb/bird2.bird.service#L3

So i think that sounds reasonable to add or even desired because it could help avoid situations where during shutdown where network interfaces are deconfigured before bird is shutdown.

Btw. there is some explanation regarding the different targets on https://systemd.io/NETWORK_ONLINE/
Including the following general recommendation:

> It is strongly recommended not to make use of this target too liberally

So yeah, i'm not convinced that network-online would be a good fit.

With `nss-lookup.target` i also see the problem that i don't think it can't be assumed that dns would be working at the point where bird should start. If no local resolver is beeing used there might just be no route to the dns server until bird is started and working.
