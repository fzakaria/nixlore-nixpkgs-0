From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lx-music-desktop: force X11 backend by default
Date: Tue, 09 Jun 2026 15:21:08 +0000
Message-ID: <529068.c4661268477@nixpkgs.nixlore.dev>
In-Reply-To: <529068@nixpkgs.nixlore.dev>
References: <529068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529068#issuecomment-4661268477
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My point is that, in my testing, this does not introduce crashes or abnormal exits; it only changes the Electron/Chromium display backend. Without this flag, `lx-music-desktop` is currently not really usable for me with the Wayland path: the main window may stay hidden, window dragging/positioning, the tray icon, and the desktop lyrics window are broken. With this flag, those issues disappear.

AFAIK, using the X11 backend for Electron applications also causes some other issues, such as blurry rendering, inconsistent scaling factors, mismatched UI details, IME issues and so on. I agree with you that using the Wayland backend natively breaks some functionalities of lx-music-desktop, but there are different issues regarding using XWayland applications under Wayland, too. I think that that is an inevitable tradeoff given the lack of Wayland protocol's features and Electron's incapability.

> I understand the concern about consistency with `NIXOS_OZONE_WL` and about surprising users who explicitly opted into Wayland. I have a policy question here: does nixpkgs generally avoid package-specific runtime workarounds even when the package is not usable in a common setup? **My expectation was that nixpkgs should prefer a working default package**,at least until upstream fixes the Wayland issues.

Since `NIXOS_OZONE_WL` is an opt-in option, just as what @jian-lin said, most users will by default use the X11 backend for Electron applications if the variable is not set, so I consider this default is reasonable and already covers your proposed scenario. And when enabling this environment variable globally, users should understand the implications of doing this. Please consider further restricting the scope of this environment variable to each application's execution or explicitly opting out.
