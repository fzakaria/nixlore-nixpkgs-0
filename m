From: "twassman" <twassman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkvtoolnix: opening file chooser leads to crash
Date: Wed, 19 Nov 2025 23:32:37 +0000
Message-ID: <463016.c3555075046@nixpkgs.nixlore.dev>
In-Reply-To: <463016@nixpkgs.nixlore.dev>
References: <463016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463016#issuecomment-3555075046
X-GitHub-Login: twassman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply. When running in a pure shell, the app does not crash (but opens the Qt file picker, not the GNOME/Nautilus one, as was previous behaviour for me).

After doing some poking around in my environment variables, it appears that there's been a change to my `XDG_DATA_DIRS`, which no longer point to GTK3 GSettings schemas (apparently with the GNOME 49 update), leading to this issue. I'm not familiar enough with NixOS packaging to tell if this should be fixed on the app side (e.g. by changing how it is wrapped) or on the GNOME side, but ostensibly the latter, as that's where the breakage seems to have occurred.
