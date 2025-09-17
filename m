From: "aexoxea" <aexoxea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde-plasma-6.4.5: crash
Date: Wed, 17 Sep 2025 08:28:14 +0000
Message-ID: <442630.c3301907110@nixpkgs.nixlore.dev>
In-Reply-To: <442630@nixpkgs.nixlore.dev>
References: <442630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442630#issuecomment-3301907110
X-GitHub-Login: aexoxea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on what's in and linked from the bug reports, it _appears_ the crash occurs where:

1. KDE Plasma's media player infrastructure attempts to display cover art.
2. The Qt version is `6.9.2`.

The crash doesn't appear to be specific to the KDE Plasma version.

One of my systems (on `nixos-unstable`) is affected and I'm currently trying out the following workaround – will update here if it's not fully effective, but it seems to be for now:

- Disabled Media Player applet in each System Tray widget (this system has multiple displays and I have a System Tray on each because reasons).
- Disabled media controls on the lock screen.
- Disabled multimedia integration plugins under KDE Connect (may not be needed, but out of an abundance of caution).

Fingers crossed for an upstream patch of some variety soon 🤞!
