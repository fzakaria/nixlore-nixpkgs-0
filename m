From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolvconf: don't restart nsncd on resolv.conf changes
Date: Tue, 01 Dec 2026 22:32:25 +0000
Message-ID: <563122.c7327996902@nixpkgs.nixlore.dev>
In-Reply-To: <563122@nixpkgs.nixlore.dev>
References: <563122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563122#issuecomment-7327996902
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Étienne,

I tested bcc242291402 on my NixOS 26.05 configuration and compared the original and patched modules in 14 isolated openresolv runs. Two resolver changes issued zero restart requests with nsncd after the patch and the same two restart requests with glibc nscd. Explicit restart hooks still ran with either backend.

In a separate loopback test, nsncd picked up the new resolver's answer with the same PID. I also ran the backport on my workstation and checked DNS over IPv4 and IPv6.

Thanks
