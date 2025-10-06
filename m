From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amazon-init: Does not wait for network to be operational
Date: Mon, 06 Oct 2025 15:40:10 +0000
Message-ID: <449166.c3372368506@nixpkgs.nixlore.dev>
In-Reply-To: <449166@nixpkgs.nixlore.dev>
References: <449166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449166#issuecomment-3372368506
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only a problem with IPv6 dual-stack and this is a known issue with `dhcpcd`  reporting ready when Ipv6 is up but Ipv4 isn't yet. The fix is we should move off scripted networking. 

Cross-linking the other issue where this was discussed: https://github.com/NixOS/amis/issues/110#issuecomment-3216545583

PRs welcome to do that. I'm currently kind of swamped.  Workaround for the issue is disabling IPv6 in your subnets
