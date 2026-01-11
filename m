From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: fix service not starting due to missing nameservers
Date: Sun, 11 Jan 2026 16:44:08 +0000
Message-ID: <477843.c3735001717@nixpkgs.nixlore.dev>
In-Reply-To: <477843@nixpkgs.nixlore.dev>
References: <477843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477843#issuecomment-3735001717
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I got this wrong: I thought that `override_local_dns` was somehow about how the Headscale server itself resolved DNS.
I will need to update the option description and the commit message.

Regarding the default value, I agree with you (now that I understand the situation):
- Overriding local DNS isn't required for DNS resolution of other nodes in the Tailnet, which is already provided by MagicDNS (which the NixOS module and the upstream code both enable by default). Just note that this still requires setting a base domain.
- Use cases for overriding the clients' local DNS servers are rather advanced, like using private nameservers inside the Tailnet.

But I'd still like to get some input from @kradalby, who is both the main contributor to the upstream project as well as a maintainer of the NixOS module.
