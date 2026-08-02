From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Sun, 02 Aug 2026 20:09:07 +0000
Message-ID: <547607.rc3700183468@nixpkgs.nixlore.dev>
In-Reply-To: <547607.patch.630853792e56@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev> <547607.patch.630853792e56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#discussion_r3700183468
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/romm.nix b/nixos/modules/services/web-apps/romm.nix
> @@ -0,0 +1,470 @@
> [...]
> +      serviceConfig = commonServiceConfig // {
> +        ExecStart = "${cfg.package}/bin/romm-watcher ${cfg.dataDir}/library";
> +      };
> +    };
> +
> +    services.nginx = lib.mkIf cfg.nginx.enable {
> +      enable = true;
> +      recommendedProxySettings = true;

please move this inside each `location` block, to avoid modifying other hosts the user has set up which rely on this being set to false.
