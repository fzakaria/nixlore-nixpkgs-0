From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 23 Jul 2026 21:02:24 +0000
Message-ID: <527821.rc3641370622@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3639718124@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3639718124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3641370622
X-GitHub-Login: imnotpoz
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

addressed with this inside of `mkMerge`:

```nix
(let
  iocaineDep = {
    requires = [ "iocaine.service" ];
    after = [ "iocaine.service" ];
    serviceConfig.SupplementaryGroups = [ "iocaine" ];
  };
in {
  nginx = mkIf (config.services.nginx.enable && hasUDSbind) iocaineDep;
  caddy = mkIf (config.services.caddy.enable && hasUDSbind) iocaineDep;
})
```
