From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Sun, 03 May 2026 12:39:32 +0000
Message-ID: <515904.rc3178121618@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3177413096@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3177413096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3178121618
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,309 @@
> [...]
> +      sed -i 's/skuid tor/skuid 1/' ruleset.conf
> +      sed -i 's/skuid squid/skuid 2/' ruleset.conf
> +    '';
> +
> +    # Here are the nftables for the routing operations. As you may notice the
> +    # family is "inet" so it handles both IPv4 and IPv6, but there are no rules
> +    # regarding IPv6 traffic, so it gets simply dropped at the end of filter
> +    # chains. That's on purpose as IPv6 has not been tested.

Commented both in the client and router enable options.
