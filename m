From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 16 Oct 2026 12:14:57 +0000
Message-ID: <560431.rc4294535771@nixpkgs.nixlore.dev>
In-Reply-To: <560431.r5547547372@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev> <560431.r5547547372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#discussion_r4294535771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -130,41 +152,44 @@ in
> [...]
> +    networking.firewall = {
> +      allowedTCPPorts = lib.mkIf cfg.openFirewall ports.tcp;
> +      allowedUDPPorts = lib.mkIf cfg.openFirewall ports.udp;
> +      interfaces = lib.genAttrs cfg.firewallInterfaces (_: {
> +        allowedTCPPorts = ports.tcp;
> +        allowedUDPPorts = ports.udp;
> +      });
> +    };

I don't think we want to open the ports everywhere, just on the interface in the option.
