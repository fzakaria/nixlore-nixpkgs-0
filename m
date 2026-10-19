From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memgraph: init at 3.14.0
Date: Mon, 19 Oct 2026 22:21:08 +0000
Message-ID: <548777.rc4319464759@nixpkgs.nixlore.dev>
In-Reply-To: <548777.patch.b321231e0d0e@nixpkgs.nixlore.dev>
References: <548777@nixpkgs.nixlore.dev> <548777.patch.b321231e0d0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548777#discussion_r4319464759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/memgraph.nix b/nixos/modules/services/databases/memgraph.nix
> @@ -0,0 +1,170 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    networking.firewall.allowedTCPPorts = [
> +      cfg.settings.bolt-port
> +      cfg.settings.metrics-port
> +      cfg.settings.monitoring-port
> +    ];

This should be gated behind an openFirewall option
