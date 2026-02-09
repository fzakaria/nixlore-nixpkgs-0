From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Mon, 09 Feb 2026 09:08:00 +0000
Message-ID: <485123.c3870337618@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3870337618
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hold on, are we talking about setting `XDG_DATA_DIRS` in the desktop session, or does UWSM itself somehow rely on those session files? Because if it does, that makes no sense to me - it should be the one providing the sessions, not reading them.

`uwsm start -eD Hyprland hyprland.desktop` is what used to work

now I have to start uwsm like this to have it get access to the desktop file:

`uwsm start -eD Hyprland ${pkgs.hyprland}/share/wayland-sessions/hyprland.desktop`

> OK, I have no idea why it's doing that, but I'm basically positive it's not correct. 

From the readme:
```
Can work with Desktop entries from `wayland-sessions` in XDG data hierarchy and/or be included in them.

    - Actively select and launch compositor from Desktop entry (which is used as compositor instance ID):
```

Soo uwsm is simply searching the xdg dirs for the hyprland.desktop entries, and since the wayland-sessions are not in the xdg dirs anymore, its failing, which used to be in there: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3870199106 / there is no way to find the hyprland.desktop file via XDG envs anymore

I dont see why it shouldnt behave that way?
