From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/webhook: adopt, use socket activation, add hardening option
Date: Tue, 01 Dec 2026 20:34:31 +0000
Message-ID: <587339.rc4760596875@nixpkgs.nixlore.dev>
In-Reply-To: <587339.patch.acace54ee944@nixpkgs.nixlore.dev>
References: <587339@nixpkgs.nixlore.dev> <587339.patch.acace54ee944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587339#discussion_r4760596875
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -201,24 +267,36 @@ in
>        ${defaultUser} = { };
>      };
>  
> -    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
> +    networking.firewall.allowedTCPPorts =
> +      mkIf (cfg.openFirewall && (cfg.listenStream == "${cfg.ip}:${toString cfg.port}"))

Seems like `cfg.openFirewall && (cfg.listenStream == "${cfg.ip}:${toString cfg.port}")` should be an assertion - if you've specified to open the firewall but overridden `listenStream` so that it no longer matches `ip:port`, something has probably gone wrong.
