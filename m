From: "msdone-lwt" <msdone-lwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lx-music-desktop: force X11 backend by default
Date: Tue, 09 Jun 2026 07:31:48 +0000
Message-ID: <529068.c4657294602@nixpkgs.nixlore.dev>
In-Reply-To: <529068@nixpkgs.nixlore.dev>
References: <529068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529068#issuecomment-4657294602
X-GitHub-Login: msdone-lwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed explanation and for reviewing this.

I agree that `--ozone-platform=x11` selects the X11 Ozone backend, so in a Wayland session it effectively makes the application use X11/XWayland. My point is that, in my testing, this does not introduce crashes or abnormal exits; it only changes the Electron/Chromium display backend. Without this flag, `lx-music-desktop` is currently not really usable for me with the Wayland path: the main window may stay hidden, window dragging/positioning, the tray icon, and the desktop lyrics window are broken. With this flag, those issues disappear.

I understand the concern about consistency with `NIXOS_OZONE_WL` and about surprising users who explicitly opted into Wayland. I have a policy question here: does nixpkgs generally avoid package-specific runtime workarounds even when the package is not usable in a common setup? **My expectation was that nixpkgs should prefer a working default package**,at least until upstream fixes the Wayland issues.

The local `symlinkJoin` wrapper is useful for my own system, but it still leaves the nixpkgs package broken for users who hit this issue. If forcing X11 in the package is not acceptable, what would be the preferred nixpkgs-side way to handle an Electron application that is currently broken under the generic Wayland setup?
