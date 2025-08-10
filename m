From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking.wireguard: resetting DHCPCD will remove IP address of WG interface
Date: Sun, 10 Aug 2025 09:41:20 +0000
Message-ID: <432379.c3172505912@nixpkgs.nixlore.dev>
In-Reply-To: <432379@nixpkgs.nixlore.dev>
References: <432379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432379#issuecomment-3172505912
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this should do the trick:
```
networking.dhcpcd.denyInterfaces = lib.attrNames config.networking.wireguard.interfaces;
```
