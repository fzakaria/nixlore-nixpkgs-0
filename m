From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 22 Feb 2026 22:11:05 +0000
Message-ID: <446307.c3941802927@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3941802927
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi thanks for the feedback. Some quick answers from my phone.

1. Looks like a crowdsec "feature"
2. The simplest way is to send your caddy logs to journald. I'll look into adding an option to allow easier log file access 
3. Not sure we can do much about this in this PR. I see you use iptables, maybe switching to nftables will make a difference?
4. There are nixos options in this module to configure the parsers and all other configurations that are then converted into yaml files in etc automatically by the module. We could add a whitelists option, but I would still encourage users to understand the upstream project's native configuration
5. For community lists, you can try my PR #486054 
I haven't marked it as ready yet because it's still targeting my fork, but it's fully usable. Please also suggest any blocklists you use to the upstream if they don't list them already.
