From: "Gako358" <Gako358@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: XDG_CURRENT_DESKTOP set to start-hyprland when starting with UWSM
Date: Thu, 08 Jan 2026 12:55:36 +0000
Message-ID: <476375.c3723757434@nixpkgs.nixlore.dev>
In-Reply-To: <476375@nixpkgs.nixlore.dev>
References: <476375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476375#issuecomment-3723757434
X-GitHub-Login: Gako358
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on uwsm 0.26 and Hyprland 0.53.0, i still get the warning.
I start from greet, with: `command = "${config.programs.hyprland.package}/bin/Hyprland --config ${hyprlandConfig}";`

If i run instead: `command = "${lib.getExe config.programs.uwsm.package} start -e -D Hyprland hyprland-uwsm.desktop";`
Then everything freeze on startup, have to force boot and choose other generation.

The hyprlandConfig is:

```
  hyprlandConfig = pkgs.writeText "greetd-hyprland-config" ''
    exec-once = ${config.programs.regreet.package}/bin/regreet -L trace; hyprctl dispatch exit
    exec = systemctl --user import-environment
    debug:disable_logs = false
    misc {
        disable_hyprland_logo = true
        disable_splash_rendering = true
    }
  '';
```

I get the warning now, but all seem to work, except hyprpaper. There is no error on hyprpaper, so i assume hyprland is being runned in debug mode?
