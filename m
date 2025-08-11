From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: change firewall backend priority
Date: Mon, 11 Aug 2025 08:12:31 +0000
Message-ID: <432083.c3173699161@nixpkgs.nixlore.dev>
In-Reply-To: <432083@nixpkgs.nixlore.dev>
References: <432083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432083#issuecomment-3173699161
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding this PR, although it solves the problem, I don't think it would be the right way to fix it. Ideally, we want to move away from iptables while allowing for users to still choose iptables when nftables does not suit them.

I put up a different PR #432610, which instead creates a NixOS option that can be changed by users to select their `libvirtd` firewall backend. On systems with nftables enabled, nftables is used, and likewise for iptables.
