From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: install skanlite & skanpage if SANE is enabled
Date: Sun, 22 Feb 2026 18:19:08 +0000
Message-ID: <493086.c3941478666@nixpkgs.nixlore.dev>
In-Reply-To: <493086@nixpkgs.nixlore.dev>
References: <493086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493086#issuecomment-3941478666
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this needs to depend on whether Xorg or Wayland is enabled, [...] if a wrapper would be installed like `nixos-scan-gui`

I believe you are misunderstanding the scope of this PR, it only affects KDE Plasma users. With Plasma enabled, enabling some hardware-related features would install the respective/supporting KDE packages (e.g. enabling PulseAudio/PipeWire would install [KDE's PulseAudio applet](https://invent.kde.org/plasma/plasma-pa), enabling CUPS/printing would install [KDE's print manager](https://invent.kde.org/plasma/print-manager), etc.) and I noticed that enabling SANE did not install KDE's scanner applications on Plasma.

skanlite & skanpage are both Qt applications, which should work on both X11 & Wayland.
