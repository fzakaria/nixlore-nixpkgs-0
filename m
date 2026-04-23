From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 13.3.0 -> 14.0rc1
Date: Thu, 23 Apr 2026 17:38:48 +0000
Message-ID: <507424.c4306504649@nixpkgs.nixlore.dev>
In-Reply-To: <507424@nixpkgs.nixlore.dev>
References: <507424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507424#issuecomment-4306504649
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For now I'm reverting to 13.3.0, but I'm trying to get a desktop portal working that has a working screenshot implementation. Currently I'm using `xdg-desktop-portal-gtk` which doesn't implement screenshot, but according to https://wiki.archlinux.org/title/XDG_Desktop_Portal `kdePackages.xdg-desktop-portal-kde`, `xdg-desktop-portal-gnome` and `xdg-desktop-portal-xapp` should work. I threw all these into my `xdg.portal.extraPortals` and `gnome`, `kde`, `xapp` into `xdg.portal.config.common.default`. The `flameshot: error: Screenshot portal timed out after 30 seconds` error is gone, but I'm still getting `flameshot: error: Unable to capture screen` (and DoorKnocker says the Screenshot portal is available).

So I've investigated the possibility of setting up a portal conf that will make i3 use it for screenshotting. None of the entries have successfully worked. `xapp`explicitly doesn't support `i3` (or `none+i3`), as indicated by logs in its services. I suspect others are the same, hitting the timeout. (Edit: this is likely the same experience for other x11 window managers)

At the same time, FWIW, I ran flameshot in i3 (with i3bar and the rest of the stock experience) and didn't see any window decorations or extra bars. Having set both those settings on. So I wonder if it's a WM-specific issue.
https://github.com/user-attachments/assets/c75b58a9-2396-46b1-a34a-1d02fa75c3a3

In short, this leaves X11 WM users with two options:
1) Remain at v14 with aforementioned settings.
2) Downgrade to v13.3.0
