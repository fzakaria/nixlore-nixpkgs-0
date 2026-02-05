From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Thu, 05 Feb 2026 15:20:39 +0000
Message-ID: <485123.c3854348266@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3854348266
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, _a_ solution to this is to just tell UWSM to launch the relevant WM directly, instead of looking for a desktop file, so instead of something like
>
> programs.uwsm.waylandCompositors.niri = {
>   # ...
>   binPath = "/run/current-system/sw/bin/niri";
>   extraArgs = [ "--session" ];
> };
>
> which is then launched via `uwsm start niri-uwsm.desktop`, one can just do
>
> ```
> uwsm start -F -- /run/current-system/sw/bin/niri --session
> ```
>
> which bypasses this issue entirely. I'm unclear what the actual solution would be going forward regarding UWSM's config options, though, because I don't think the `waylandCompositors` option works anymore.

The equivalent for Hyprland is
```
uwsm start -F -- /run/current-system/sw/bin/start-hyprland
```
but I don't think this a proper solution.

Although I also don't quite understand everything of what's causing the problem. I understand that the key issue is that `/nix/store/<hash>-desktops/share/`directory which (in my case) contains the `hyprland.desktop` is no longer added to $XDG_DATA_DIRS, but I do not yet understand how that relates to displayManager and the deprecation of the `generic` displayManager.
