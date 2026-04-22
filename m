From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Wed, 22 Apr 2026 12:30:51 +0000
Message-ID: <499230.rc3123938092@nixpkgs.nixlore.dev>
In-Reply-To: <499230.rc3122358927@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.rc3122358927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3123938092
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

Yes, it needs network connectivity for most PDUs. But from what i gather there are also cases where this wouldn't be the case like the localcmdline driver from the example or drivers using a serial connection.
For those it would be nice to start it regardless. Especially since this service might be needed to resolve any network not beeing properly online problems? :sweat_smile:

But the important question is IMHO more so whether pdudaemon can handle the network not beeing online and less about it's usefulness in that situation.
A network interruption can always happen at a later point too or the network is up but the PDUs aren't reachable or whatever. As long as that's handled somewhat gracefully and it doesn't result in a failure state which can only be resolved by restarting (or the like) i would expect the service to be started regardless.
