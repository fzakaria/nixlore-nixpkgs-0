From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logind: migrate to settings option
Date: Fri, 22 Aug 2025 07:06:25 +0000
Message-ID: <435407.rc2292900238@nixpkgs.nixlore.dev>
In-Reply-To: <435407.patch.89526e117150@nixpkgs.nixlore.dev>
References: <435407@nixpkgs.nixlore.dev> <435407.patch.89526e117150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435407#discussion_r2292900238
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/logind.nix b/nixos/modules/system/boot/systemd/logind.nix
> @@ -187,24 +79,7 @@ in
> [...]
> -        HandleHibernateKeyLongPress=${cfg.hibernateKeyLongPress}
> -        HandleLidSwitch=${cfg.lidSwitch}
> -        HandleLidSwitchExternalPower=${cfg.lidSwitchExternalPower}
> -        HandleLidSwitchDocked=${cfg.lidSwitchDocked}
> -        ${cfg.extraConfig}
> -      '';
> -    };
> +    environment.etc."systemd/logind.conf".source = configFile;

```suggestion
    environment.etc."systemd/logind.conf".text = ''
      [Login]
      ${utils.systemdUtils.lib.attrsToSection config.services.logind.settings.Login}
    '';
```

`attrsToSection` is the correct thing to use, so it respects the systemd-isms.
