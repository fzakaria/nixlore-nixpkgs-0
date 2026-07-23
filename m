From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 23 Jul 2026 16:25:01 +0000
Message-ID: <527821.rc3639718124@nixpkgs.nixlore.dev>
In-Reply-To: <527821.patch.cd3f02d26a4e@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.patch.cd3f02d26a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3639718124
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iocaine.nix b/nixos/modules/services/networking/iocaine.nix
> @@ -0,0 +1,212 @@
> [...]
> +        serviceConfig.SupplementaryGroups = [ "iocaine" ];
> +      };
> +
> +      caddy = mkIf (config.services.caddy.enable && hasUDSbind) {
> +        requires = [ "iocaine.service" ];
> +        after = [ "iocaine.service" ];
> +        serviceConfig.SupplementaryGroups = [ "iocaine" ];
> +      };

This is a bit repeated...
