From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gnome: 50.4 -> 51.0
Date: Mon, 19 Oct 2026 21:13:38 +0000
Message-ID: <559510.c6277450905@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510#issuecomment-6277450905
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also just tested gdm with various other desktops and WMs, here's a report:

Thanks! I did a few more tests after https://github.com/NixOS/nixpkgs/commit/4e7f7229bd580da74230532a2b474d2a1dbf933e to cover the cases that failed to build and to compare to `master`.

At the time of writing, `master` is 6865ebc0022b10014425935045b25592b7a587be and PR head is 4e7f7229bd580da74230532a2b474d2a1dbf933e.

> * Budgie: fails to build (budgie-backgrounds; [also on staging-next](https://hydra.nixos.org/build/349132191))

Login works on `master` and on PR head.

> * hyprland: fails to build (fix is [hyprland: use makeBinaryWrapper #573247](https://github.com/NixOS/nixpkgs/pull/573247))

Login works on `master` and on PR head via UWSM.

> * Lomiri: fails to build (fix is [[staging-next] ubports-click: fix build with __structuredAttrs #573388](https://github.com/NixOS/nixpkgs/pull/573388))

Login works on `master` and on PR head. For me, it doesn't react to any keyboard or mouse input once logged in, but that happens on any of the two revs, so I guess it's unrelated to this update.

> * Pantheon: ❌ (gdm coredumps and doesn't even launch when Pantheon is enabled, I guess some old gnome-shell libs in the system env cause issues; Pantheon and GNOME can already not be installed together due to `environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR` conflict)

Can reproduce on `master`. An eval warning also let me know that using anything other than lightdm with Pantheon breaks screen unlocking, so I guess we don't need to care too much about this combination. Pantheon also generally seems to be pretty broken right now (https://github.com/NixOS/nixpkgs/issues/573274, https://github.com/NixOS/nixpkgs/issues/556713, https://github.com/NixOS/nixpkgs/issues/556736).

> * XFCE: ❓ (If any other session was started since boot before XFCE was launched, XFCE doesn't launch complaining that a session manager is already running).

Login works on `master` and on PR head.
