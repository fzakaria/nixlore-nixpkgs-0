From: "shuuri-labs" <shuuri-labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Wed, 29 Apr 2026 12:25:47 +0000
Message-ID: <487367.c4343631172@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-4343631172
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for running the tests @PatrickDaG! pushed a fix for both failures:

- **server-management** - the test nodes all had `oidcConfigEndpoint` pointing to `idp.test` which obviously doesn't resolve in the test VM. the management binary tries to fetch the OIDC discovery endpoint on startup and bails. removed it from all three test nodes and the default (empty string) lets it start without attempting OIDC discovery.

- **server-relay**: the iptables check was looking at the `INPUT` chain directly (`iptables -L INPUT -n`), but NixOS firewall puts the actual port rules in the `nixos-fw` sub-chain and just jumps to it from `INPUT`. changed it to `iptables -L -n` so it searches all chains.
