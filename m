From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: enable by default
Date: Tue, 24 Mar 2026 08:43:32 +0000
Message-ID: <477049.c4116387915@nixpkgs.nixlore.dev>
In-Reply-To: <477049@nixpkgs.nixlore.dev>
References: <477049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477049#issuecomment-4116387915
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, I believe waydroid is still broken by default (linked issue).
I wouldn't want to rush this change just because of it, of course; I would prefer a patch specifically for it for the time being, which is what https://github.com/NixOS/nixpkgs/pull/466473 was intended to be.

I am not a waydroid user and sadly lack free time to work through this atm, but are you certain that this is related to iptables vs nftables? It seems unlikely to me to be the kernel, because NixOS only uses the iptables frontend by default, backed by the nftables compat kernel module.

Additionally, the waydroid module should include an assertion prompting users to switch to nftables if that's required for it to work. Because this PR is only about a default anyway, but users could have either the iptables or firewalld backend enabled by choice.
