From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: fix shellcheck for bridge reload
Date: Thu, 04 Jun 2026 09:17:09 +0000
Message-ID: <527817.c4620748580@nixpkgs.nixlore.dev>
In-Reply-To: <527817@nixpkgs.nixlore.dev>
References: <527817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527817#issuecomment-4620748580
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
br0-netdev-reload[1653]: Error: argument "" is wrong: "dev" not a valid ifname
systemd[1]: br0-netdev.service: Control process exited, code=exited, status=255/EXCEPTION
```
The problem here is that if a bridge with has no interfaces, the file will contain a single empty line, which will result in the while loop running one iteration with `""` as interface name and fail to reload the bridge. So, it's actually better to read words, not lines.
