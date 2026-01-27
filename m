From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 27 Jan 2026 11:30:18 +0000
Message-ID: <442904.rc2731559542@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2731559542
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,251 @@
> [...]
> +      817
> +    ];
> +
> +    boot.kernel.sysctl = {
> +      "net.ipv4.ip_forward" = 1;
> +      "net.ipv6.conf.all.forwarding" = 1;
> +    };
> +  };

Could you add a comment for why this is necessary?
I wouldn't be super surprised if this option is used in an application such as this, or that some iptables functionality is overloaded here somehow, but I would be a _little_ surprised.

AFAIK these are mainly when you receive packets destined for other machines, which I wouldn't think an application firewall like this should do..
