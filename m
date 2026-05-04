From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Mon, 04 May 2026 17:33:28 +0000
Message-ID: <515904.rc3183312464@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3181855200@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3181855200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3183312464
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,306 @@
> [...]
> +            type nat hook prerouting priority ${toString cfg.natPriority}
> +
> +            ip daddr @reserved_subnets ip daddr != ${cfg.virtualAddrNetworkIPv4} return
> +            ip saddr @excluded_sources return
> +            ip daddr @excluded_destinations return
> +
> +            ip protocol udp udp dport 53 redirect to :9053
> +            ip protocol tcp tcp flags syn redirect to :9040

Now ports are parameters
