From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdudess: drop
Date: Thu, 15 Oct 2026 04:00:40 +0000
Message-ID: <563002.c6184088313@nixpkgs.nixlore.dev>
In-Reply-To: <563002@nixpkgs.nixlore.dev>
References: <563002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563002#issuecomment-6184088313
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the gtk2 dep is actually stale: on the release-26.05 branch, if I remove the dependency from package.nix, avrdudess still starts (with a warning to stderr "Gtk not found (missing LD_LIBRARY_PATH to libgtk-x11-2.0.so.0?), using built-in colorscheme", but the GUI does render).

https://www.mono-project.com/docs/gui/winforms/#history looks related: avrdudess uses Windows.Forms, which Mono previously implemented on top of Gtk, but they've reimplemented it natively.

(On master, avrdudess crashes at startup, at first glance because it does not have https://github.com/ZakKemble/AVRDUDESS/commit/05c4fc33e3355c199091d331904d69bec031f29d, but the UI does pop up for a split second before it crashes.)
