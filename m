From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Wed, 22 Apr 2026 07:49:42 +0000
Message-ID: <499230.rc3122358927@nixpkgs.nixlore.dev>
In-Reply-To: <499230.patch.9508002438eb@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.patch.9508002438eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3122358927
X-GitHub-Login: herbetom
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

```suggestion
      after = [ "network.target" ];
```

If it isn't a problem that full network connectivity isn't reached it's typically  better (AFAIK) to use `network.target` instead of `network-online.target`. That way it's also usable from localhost in case there are network problems.

More info can be found here:

https://systemd.io/NETWORK_ONLINE/
