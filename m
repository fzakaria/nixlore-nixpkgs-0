From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome: unstable (crash)
Date: Tue, 01 Dec 2026 18:52:42 +0000
Message-ID: <596140.c7321726823@nixpkgs.nixlore.dev>
In-Reply-To: <596140@nixpkgs.nixlore.dev>
References: <596140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596140#issuecomment-7321726823
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to hear you're having problems. Let's take a look at your crashes one by one.

### `gnome-crash.txt`

I'm pretty sure this is https://gitlab.gnome.org/GNOME/mutter/-/work_items/4800, possibly also https://gitlab.gnome.org/GNOME/mutter/-/work_items/4872.

Upstream suggests this may be caused by buggy extensions. This is consistent with `org.gnome.Shell.Extensions` stack traces in your logs right before the crash. You might want to try reproducing this crash with extensions disabled.

### `gnome-crash-when-opening-browser.txt`

Stack trace is exactly the same as the one in `gnome-crash.txt` from what I can tell. Surrounding logs also look similar.

### `gnome-crash-when-opening-browser-window.txt`

Same here.

### `gnome-terminal-crash.txt`

This one looks different. I'm unsure about the exact cause of this crash (haven't done any further investigation), but if you can reliably reproduce it, this segfault might be worth investigating and reporting upstream.
