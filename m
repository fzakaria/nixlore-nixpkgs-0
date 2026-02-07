From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Sat, 07 Feb 2026 16:27:28 +0000
Message-ID: <485123.c3864791075@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3864791075
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But if displayManager is enabled, tty1 is kinda stuck at `[ OK ] Reached target Graphical Interface.`

You can switch to tty2 (Alt + F2), login, `systemd start getty@tty2` and switch back to tty1. Then uwsm should work.

But this is a workaround at best.

After trying both workarounds mentioned in #474174, only setting `environment.pathsToLink` works. The other option, setting `XDG_DATA_DIRS` fails eval with:

```
error: attribute 'desktops' missing
┃        at /nix/store/7das31nqj3ipx6jlaf9cyc3c4zhf8r5b-source/modules/window-manager/h…
┃            14|         lib.mkIf (cfg.sessionPackages != []) [
┃            15|           "${cfg.sessionData.desktops}/share"
┃              |              ^
┃            16|         ];
```

What's the correct way for Hyprland users without a display manager to use UWSM now?
