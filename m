From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 13.3.0 -> 14.0rc1
Date: Thu, 23 Apr 2026 14:03:36 +0000
Message-ID: <507424.c4305058684@nixpkgs.nixlore.dev>
In-Reply-To: <507424@nixpkgs.nixlore.dev>
References: <507424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507424#issuecomment-4305058684
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh shoot, that's not good. To be honest, I assumed this worked fine, given the lack of issues opened about this in the flameshot repo. To be clear, is this the case with "Legacy X11 screenshot" enabled?

It """works""" with Legacy X11 screenshot option enabled, but it behaves differently than before. The screenshot is now a windows instead of the previous fullscreen overlay, which means the WM can add borders, gaps to it, and I see my bar 2 times: once from my WM and once on the screenshot window that flameshot creates. Possibly it has other annoyances due to this implementation and it warns about possible removal in the future, I don't recommend using this option.

For now I'm reverting to 13.3.0, but I'm trying to get a desktop portal working that has a working screenshot implementation.
Currently I'm using `xdg-desktop-portal-gtk` which doesn't implement screenshot, but according to https://wiki.archlinux.org/title/XDG_Desktop_Portal `kdePackages.xdg-desktop-portal-kde`, `xdg-desktop-portal-gnome` and `xdg-desktop-portal-xapp` should work. I threw all these into my `xdg.portal.extraPortals` and `gnome`, `kde`, `xapp` into `xdg.portal.config.common.default`. The `flameshot: error: Screenshot portal timed out after 30 seconds` error is gone, but I'm still getting `flameshot: error: Unable to capture screen` (and DoorKnocker says the Screenshot portal is available).
