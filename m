From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: add option to restart when config changes
Date: Wed, 30 Sep 2026 12:53:51 +0000
Message-ID: <549706.rc4144772997@nixpkgs.nixlore.dev>
In-Reply-To: <549706.patch.1af867944f35@nixpkgs.nixlore.dev>
References: <549706@nixpkgs.nixlore.dev> <549706.patch.1af867944f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549706#discussion_r4144772997
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -423,6 +445,16 @@ in
>      systemd.user.sockets.pipewire.wantedBy = mkIf cfg.socketActivation [ "sockets.target" ];
>      systemd.user.sockets.pipewire-pulse.wantedBy = mkIf cfg.socketActivation [ "sockets.target" ];
>  
> +    # Restart services when configs change
> +    systemd.services.pipewire.restartTriggers = mkIf cfg.restartOnConfigChange [ configs ];
> +    systemd.user.services.pipewire.restartTriggers = mkIf cfg.restartOnConfigChange [ configs ];
> +    systemd.services.pipewire-pulse.restartTriggers = mkIf cfg.restartOnConfigChange [ configs ];
> +    systemd.user.services.pipewire-pulse.restartTriggers = mkIf cfg.restartOnConfigChange [ configs ];

Triggering on PipeWire's own config inputs, without `wireplumber.configPackages` (nixfmt-formatted):

```suggestion
    systemd.services.pipewire.restartTriggers = mkIf cfg.restartOnConfigChange (
      configPackages ++ [ extraConfigPkg ]
    );
    systemd.user.services.pipewire.restartTriggers = mkIf cfg.restartOnConfigChange (
      configPackages ++ [ extraConfigPkg ]
    );
    systemd.services.pipewire-pulse.restartTriggers = mkIf cfg.restartOnConfigChange (
      configPackages ++ [ extraConfigPkg ]
    );
    systemd.user.services.pipewire-pulse.restartTriggers = mkIf cfg.restartOnConfigChange (
      configPackages ++ [ extraConfigPkg ]
    );
```
