From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nat: don't put ifname wildcards in nftables sets
Date: Sat, 21 Nov 2026 15:33:09 +0000
Message-ID: <565287.c7064965120@nixpkgs.nixlore.dev>
In-Reply-To: <565287@nixpkgs.nixlore.dev>
References: <565287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565287#issuecomment-7064965120
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think this fix works, because nftables uses `*` as a wildcard, not `+`. `+` is an iptables wildcard. In fact, the same issue is there in `nixos/modules/services/networking/firewall-nftables.nix`, where `trustedInterfaces` is built the same way. It would be good to update the PR to also address that, because the fix would be similar.
