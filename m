From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/thermald: follow upstream as much as possible
Date: Fri, 13 Nov 2026 11:48:33 +0000
Message-ID: <587565.rc4562895302@nixpkgs.nixlore.dev>
In-Reply-To: <587565.patch.8fb42fbc74ff@nixpkgs.nixlore.dev>
References: <587565@nixpkgs.nixlore.dev> <587565.patch.8fb42fbc74ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587565#discussion_r4562895302
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -61,6 +61,8 @@ in
>              ${if cfg.configFile != null then "--config-file ${cfg.configFile}" else "--adaptive"} \
>              --dbus-enable
>          '';
> +        Restart = "on-failure";
> +        RestartSec = "5s";
>        };
>      };

```suggestion
systemd.packages = [ cfg.package ];

    systemd.services.thermald = {
      documentation = [ "man:thermald(8)" ];
      wantedBy = [ "multi-user.target" ];
      aliases = [ "dbus-org.freedesktop.thermald.service" ];
      startLimitBurst = 25;
      startLimitIntervalSec = 150;
      serviceConfig = {
        PrivateNetwork = true;
        RestartSec = "5s";
        ExecStart = [
          ""
          (lib.concatStringsSep " " (
            [
              "${cfg.package}/sbin/thermald"
              "--systemd"
              "--dbus-enable"
              (if cfg.configFile != null then "--config-file ${cfg.configFile}" else "--adaptive")
            ]
            ++ lib.optional cfg.debug "--loglevel=debug"
            ++ lib.optional cfg.ignoreCpuidCheck "--ignore-cpuid-check"
          ))
        ];
      };
    };
```
