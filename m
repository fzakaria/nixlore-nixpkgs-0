From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Thu, 25 Sep 2025 03:38:50 +0000
Message-ID: <445583.rc2377609617@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2377320312@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2377320312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2377609617
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    echo "Building package: clipboard-history-wayland"
> +    cargo build $flagsArray --package clipboard-history-wayland --no-default-features
> +    echo "Building package: clipboard-history"
> +    cargo build $flagsArray --package clipboard-history
> +    echo "Building package: clipboard-history-tui"
> +    cargo build $flagsArray --package clipboard-history-tui
> +    echo "Building package: clipboard-history-egui"
> +    cargo build $flagsArray --package clipboard-history-egui

Does this code, that claude came up with, look reasonable?
```nix
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.ringboard;
in
{
  options.services.ringboard = {
    enable = lib.mkEnableOption "Ringboard clipboard manager";
    package = lib.mkPackageOption pkgs "ringboard" { };
  };

  config = lib.mkIf cfg.enable {
    systemd.user.services.ringboard-server = {
      description = "Ringboard server";
      documentation = [ "https://github.com/SUPERCILEX/clipboard-history" ];
      after = [ "multi-user.target" ];
      wantedBy = [ "multi-user.target" ];
      environment.RUST_LOG = "trace";
      serviceConfig = {
        Type = "notify";
        ExecStart = "${cfg.package}/bin/ringboard-server";
        Restart = "on-failure";
        Slice = "session-ringboard.slice";
      };
    };

    systemd.user.services.ringboard-x11 = {
      description = "Ringboard clipboard listener (X11)";
      documentation = [ "https://github.com/SUPERCILEX/clipboard-history" ];
      requires = [ "ringboard-server.service" ];
      after = [
        "ringboard-server.service"
        "graphical-session.target"
      ];
      bindsTo = [ "graphical-session.target" ];
      # Only enable if X11 session
      wantedBy = lib.mkIf (config.services.xserver.enable) [ "graphical-session.target" ];
      unitConfig.ConditionEnvironment = "XDG_SESSION_TYPE=x11";
      environment.RUST_LOG = "trace";
      serviceConfig = {
        Type = "exec";
        ExecStart = "${cfg.package}/bin/ringboard-x11";
        Restart = "on-failure";
        Slice = "session-ringboard.slice";
      };
    };

    systemd.user.services.ringboard-wayland = {
      description = "Ringboard clipboard listener (Wayland)";
      documentation = [ "https://github.com/SUPERCILEX/clipboard-history" ];
      requires = [ "ringboard-server.service" ];
      after = [
        "ringboard-server.service"
        "graphical-session.target"
      ];
      bindsTo = [ "graphical-session.target" ];
      # Only enable if Wayland is configured
      wantedBy = lib.mkIf (config.programs.wayland.enable or false) [ "graphical-session.target" ];
      unitConfig.ConditionEnvironment = "XDG_SESSION_TYPE=wayland";
      environment.RUST_LOG = "trace";
      serviceConfig = {
        Type = "exec";
        ExecStart = "${cfg.package}/bin/ringboard-wayland";
        Restart = "on-failure";
        Slice = "session-ringboard.slice";
      };
    };

    systemd.user.slices.session-ringboard = {
      description = "Ringboard clipboard services";
    };

    environment.systemPackages = [ cfg.package ];
  };
}

```
