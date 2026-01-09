From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsm: set default for waylandCompositors
Date: Fri, 09 Jan 2026 16:01:18 +0000
Message-ID: <474174.c3729528531@nixpkgs.nixlore.dev>
In-Reply-To: <474174@nixpkgs.nixlore.dev>
References: <474174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474174#issuecomment-3729528531
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sddm does not recognize hyprland-uwsm session now
>
> ```nix
>  error: Default graphical session, 'hyprland-uwsm', not found.
>        Valid names for 'services.displayManager.defaultSession' are:
>          hyprland
> ```
Just updated flake with nixos-unstable bump and seeing this, as well.

> > That's because it was removed... not actually required. just use Hyprland.desktop file now
>
> It wasn't. Can you try this in a repl?
>
> ```nix
> :b (builtins.elemAt 0 config.services.displayManager.sessionPackages)
> ```
>
> replacing `0` with whatever position hyprland is in. After it builds (should just give you the outPath directly), check `$out/share/wayland-sessions` for both `hyprland.desktop` and `hyprland-uwsm.desktop`. If the latter doesn't show up, I might've incorrectly set the `NO_UWSM` flag.
```bash
nix-repl> builtins.elemAt nixosConfigurations.khanelinix.config.services.displayManager.sessionPackages 3
«derivation /nix/store/3n1zkh7rdj16dbhxkmvz6khvs06pbh0j-hyprland-0.53.1.drv»

nix-repl> :b (builtins.elemAt nixosConfigurations.khanelinix.config.services.displayManager.sessionPackages 3)
copying path '/nix/store/67q1ahpil758hsspghr8bv0wg5c5vyd0-hyprland-0.53.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/5iv1y4bsdaxzw9anjnmhl23zgyhbpjwf-hyprland-0.53.1' from 'https://cache.nixos.org'...
copying path '/nix/store/j18dmx06ir88734zlcda34m552d6jb1z-hyprland-0.53.1-dev' from 'https://cache.nixos.org'...

This derivation produced the following outputs:
  dev -> /nix/store/j18dmx06ir88734zlcda34m552d6jb1z-hyprland-0.53.1-dev
  man -> /nix/store/67q1ahpil758hsspghr8bv0wg5c5vyd0-hyprland-0.53.1-man
  out -> /nix/store/5iv1y4bsdaxzw9anjnmhl23zgyhbpjwf-hyprland-0.53.1

tree /nix/store/5iv1y4bsdaxzw9anjnmhl23zgyhbpjwf-hyprland-0.53.1/share/wayland-sessions
 /nix/store/5iv1y4bsdaxzw9anjnmhl23zgyhbpjwf-hyprland-0.53.1/share/wayland-sessions
├──  hyprland-uwsm.desktop
└──  hyprland.desktop

cat /nix/store/5iv1y4bsdaxzw9anjnmhl23zgyhbpjwf-hyprland-0.53.1/share/wayland-sessions/hyprland-uwsm.desktop
[Desktop Entry]
Name=Hyprland (uwsm-managed)
Comment=An intelligent dynamic tiling Wayland compositor
Exec=uwsm start -e -D Hyprland hyprland.desktop
TryExec=uwsm
DesktopNames=Hyprland
Type=Application
```
My `nh` switch though says it was removed
```bash
<<< /run/current-system
>>> /nix/store/kpvppai77lw7j4r1cymp7q7r0kbpg3sl-nixos-system-khanelinix-26.05.20260108.3497aa5

CHANGED
...

REMOVED
...
[R.] hyprland-uwsm            <none>
```
Removing the default and logging in I see it as the `Hyprland (uwsm-managed)` there now.

Looking at the code for `sessionPackages` and `defaultSession`... i'm not sure how it would have worked before. It seems to need to be specified in the package's `passthru.providedSessions` ?
