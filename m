From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-stable: NoSuchElementException
Date: Sun, 30 Aug 2026 22:29:40 +0000
Message-ID: <557751.c5471654286@nixpkgs.nixlore.dev>
In-Reply-To: <557751@nixpkgs.nixlore.dev>
References: <557751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557751#issuecomment-5471654286
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad about not noticing that backtrace contains full paths, sorry.

I grabbed that exact build from Hydra, and it works here under X.org

Then I launched Weston with X11 backend, under a completely fresh user (well, also, fresh DBus session, I don't have a real system-wide DBus session running), XTerm doesn't launch (this was a check for X11 not being available), LibreOffice tries to find X11 but fails, then launches under Wayland and more or less works.

Testing XWayland would take a bit more effort, as I want `--backend=x11` so I cannot just run in a container with masked out X.org socket, and Weston seems to wants to run XWayland also as :0. Is $DISPLAY (not $WAYLAND_DISPLAY — the X11 version) set in your environment when you see the crash? Can you test launching from a terminal without it? Can you easily test under a fully freshly created user (maybe within the same Gnome session)?
