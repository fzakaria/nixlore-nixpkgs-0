From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: default withLdns to false
Date: Wed, 18 Nov 2026 16:47:01 +0000
Message-ID: <571725.c6985183249@nixpkgs.nixlore.dev>
In-Reply-To: <571725@nixpkgs.nixlore.dev>
References: <571725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571725#issuecomment-6985183249
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It broke my backups this morning due to `VerifyHostKeyDNS=yes` not trusting the fingerprints anymore, and took me a while to figure out this was the reason. As far as I can tell, this was not really a security issue?

I believe it was a security issue. If you set the DNS server to a non-localhost address, ldns would trust the AD bit unconditionally, which would allow any attacker between you and your DNS server to spoof your SSH server's fingerprint.

Edit: the Arch Linux repo linked by  @philiptaron's Claude analysis has a decent write up on this issue and why it is a security issue https://gitlab.archlinux.org/archlinux/packaging/packages/openssh/-/work_items/2
