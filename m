From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 18 Jun 2026 11:21:41 +0000
Message-ID: <527821.rc3435364360@nixpkgs.nixlore.dev>
In-Reply-To: <527821.patch.cd3f02d26a4e@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.patch.cd3f02d26a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3435364360
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iocaine.nix b/nixos/modules/services/networking/iocaine.nix
> @@ -0,0 +1,254 @@
> [...]
> +        serviceConfig.SupplementaryGroups = [ "iocaine" ];
> +      };
> +
> +      caddy = mkIf hasUDSbind {
> +        requires = [ "iocaine.service" ];
> +        after = [ "iocaine.service" ];
> +        serviceConfig.SupplementaryGroups = [ "iocaine" ];
> +      };

I'd much rather have a soft-dependency by default, where the reverse proxy falls back to the actual backend when iocaine is unavailable to protect availability for legitimate users. Also configuring partial service config unconditionally is not great.


```suggestion
      nginx = mkIf (config.services.nginx.enable && hasUDSbind) {
        wants = [ "iocaine.service" ];
        after = [ "iocaine.service" ];
        serviceConfig.SupplementaryGroups = [ "iocaine" ];
      };
      caddy = mkIf (config.services.caddy.enable && hasUDSbind) {
        wants = [ "iocaine.service" ];
        after = [ "iocaine.service" ];
        serviceConfig.SupplementaryGroups = [ "iocaine" ];
      };
```
