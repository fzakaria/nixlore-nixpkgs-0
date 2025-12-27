From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] xfce.*: move to top-level
Date: Sat, 27 Dec 2025 04:25:06 +0000
Message-ID: <474484.c3693658236@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484#issuecomment-3693658236
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will look into this later, for now I think you can work on:

```
nixos/doc/manual/configuration/xfce.chapter.md:29:[](#opt-environment.systemPackages) from `pkgs.xfce`.
nixos/doc/manual/configuration/xfce.chapter.md:36:`pkgs.xfce.thunar` to [](#opt-environment.systemPackages).
nixos/modules/programs/thunar.nix:25:        example = lib.literalExpression "with pkgs.xfce; [ thunar-archive-plugin thunar-volman ]";
nixos/modules/programs/thunar.nix:33:      package = pkgs.xfce.thunar.override { thunarPlugins = cfg.plugins; };
nixos/modules/services/desktops/tumbler.nix:40:    environment.systemPackages = with pkgs.xfce; [
nixos/modules/services/desktops/tumbler.nix:44:    services.dbus.packages = with pkgs.xfce; [
nixos/modules/services/x11/desktop-managers/xfce.nix:104:      example = literalExpression "[ pkgs.xfce.xfce4-volumed-pulse ]";
nixos/modules/services/x11/desktop-managers/xfce.nix:121:        xfce.xfce4-icon-theme
nixos/modules/services/x11/desktop-managers/xfce.nix:136:        xfce.mousepad
nixos/modules/services/x11/desktop-managers/xfce.nix:137:        xfce.parole
nixos/modules/services/x11/desktop-managers/xfce.nix:138:        xfce.ristretto
nixos/modules/services/x11/desktop-managers/xfce.nix:139:        xfce.xfce4-appfinder
nixos/modules/services/x11/desktop-managers/xfce.nix:140:        xfce.xfce4-notifyd
nixos/modules/services/x11/desktop-managers/xfce.nix:141:        xfce.xfce4-screenshooter
nixos/modules/services/x11/desktop-managers/xfce.nix:142:        xfce.xfce4-session
nixos/modules/services/x11/desktop-managers/xfce.nix:143:        xfce.xfce4-settings
nixos/modules/services/x11/desktop-managers/xfce.nix:144:        xfce.xfce4-taskmanager
nixos/modules/services/x11/desktop-managers/xfce.nix:145:        xfce.xfce4-terminal
nixos/modules/services/x11/desktop-managers/xfce.nix:149:      ++ lib.optional config.powerManagement.enable xfce.xfce4-power-manager
nixos/modules/services/x11/desktop-managers/xfce.nix:156:        (if cfg.noDesktop then xfce.xfce4-volumed-pulse else xfce4-pulseaudio-plugin)
nixos/modules/services/x11/desktop-managers/xfce.nix:159:        xfce.xfwm4
nixos/modules/services/x11/desktop-managers/xfce.nix:160:        xfce.xfwm4-themes
nixos/modules/services/x11/desktop-managers/xfce.nix:164:        xfce.xfdesktop
nixos/modules/services/x11/desktop-managers/xfce.nix:166:      ++ lib.optional cfg.enableScreensaver xfce.xfce4-screensaver
nixos/modules/services/x11/desktop-managers/xfce.nix:191:          ${pkgs.runtimeShell} ${pkgs.xfce.xfce4-session.xinitrc} &
nixos/modules/services/x11/desktop-managers/xfce.nix:241:    systemd.packages = utils.removePackagesByName (with pkgs.xfce; [
nixos/modules/services/x11/desktop-managers/xfce.nix:247:    xdg.portal.configPackages = mkDefault [ pkgs.xfce.xfce4-session ];
nixos/tests/terminal-emulators.nix:112:    xfce4-terminal.pkg = p: p.xfce.xfce4-terminal;
nixos/tests/xfce.nix:23:      programs.thunar.plugins = [ pkgs.xfce.thunar-archive-plugin ];
pkgs/by-name/li/librsvg/package.nix:47:  xfce,
pkgs/by-name/li/librsvg/package.nix:215:      inherit (xfce) xfwm4;
pkgs/by-name/th/thunar-dropbox-plugin/package.nix:10:  xfce,
```
