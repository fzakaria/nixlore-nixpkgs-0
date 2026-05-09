From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-registry: fix mkIf misuse and OCI manifest test
Date: Sat, 09 May 2026 23:38:37 +0000
Message-ID: <497827.rc3214045356@nixpkgs.nixlore.dev>
In-Reply-To: <497827.rc3211860367@nixpkgs.nixlore.dev>
References: <497827@nixpkgs.nixlore.dev> <497827.rc3211860367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497827#discussion_r3214045356
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/docker-registry.nix b/nixos/modules/services/misc/docker-registry.nix
> @@ -138,49 +124,69 @@ in
> [...]
> +
> +        networking.firewall = lib.mkIf cfg.openFirewall {
> +          allowedTCPPorts = [ cfg.port ];
> +        };
> +      }
> +
> +      (lib.mkIf cfg.enableRedisCache {
> +        services.dockerRegistry.extraConfig.redis = {

Done!
