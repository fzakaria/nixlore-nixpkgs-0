From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Wed, 22 Apr 2026 15:42:34 +0000
Message-ID: <499230.rc3125161699@nixpkgs.nixlore.dev>
In-Reply-To: <499230.rc3122358927@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.rc3122358927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3125161699
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pdudaemon.nix b/nixos/modules/services/hardware/pdudaemon.nix
> @@ -0,0 +1,144 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
> +
> +    systemd.services.pdudaemon = {
> +      after = [ "network-online.target" ];

Feel free to mark them as resolved then :)
