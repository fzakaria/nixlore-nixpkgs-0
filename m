From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec-firewall-bouncer: add CAP_NET_RAW
Date: Thu, 06 Nov 2025 16:59:13 +0000
Message-ID: <459188.rc2499911814@nixpkgs.nixlore.dev>
In-Reply-To: <459188.patch.fbf15de51b4e@nixpkgs.nixlore.dev>
References: <459188@nixpkgs.nixlore.dev> <459188.patch.fbf15de51b4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459188#discussion_r2499911814
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
> @@ -371,6 +371,7 @@ in
>                AmbientCapabilities = [
>                  # Needed to be able to manipulate the rulesets
>                  "CAP_NET_ADMIN"
> +                "CAP_NET_RAW"
>                ];

@ceedubs I only tested the `nftables` mode (both managed and unmanaged). In that mode, the service is able to add IPs to the nftables ruleset without the `CAP_NET_RAW` capability.

Thus, if only the `iptables` (and also `ipset` I assume) mode requires this capability, it would be better to add it only in that case.

So something like that:
```suggestion
] ++ lib.optional ((cfg.settings.mode == "iptables") || (cfg.settings.mode == "ipset")) "CAP_NET_RAW";
```
