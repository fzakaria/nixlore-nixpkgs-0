From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crowdsec-firewall-bouncer: use cscli from the nix store instead of /run/current-system/sw/bin
Date: Sun, 04 Jan 2026 20:57:46 +0000
Message-ID: <476312.c3708419683@nixpkgs.nixlore.dev>
In-Reply-To: <476312@nixpkgs.nixlore.dev>
References: <476312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476312#issuecomment-3708419683
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm... maybe try and change this:
```diff
- StateDirectory = "crowdsec-firewall-bouncer-register";
+ StateDirectory = "crowdsec-firewall-bouncer-register crowdsec";
```
This should add the `/var/lib/crowdsec` directory although I'm unsure if this is going to use the same `/var/lib/crowdsec` (`/var/lib/private/crowdsec` to be precise) as the `crowdsec.service` does. https://tornaxo7.de/emojis/monkaHmm.png
