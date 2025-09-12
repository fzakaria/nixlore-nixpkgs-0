From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xwayland-satellite: init
Date: Fri, 12 Sep 2025 17:09:17 +0000
Message-ID: <440765.r3217798468@nixpkgs.nixlore.dev>
In-Reply-To: <440765@nixpkgs.nixlore.dev>
References: <440765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440765#pullrequestreview-3217798468
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this module actually serve any purpose? It's just adding a package to the system; is there a point to having a module over just recommending users add the package manually? There's no actual configuration. No dependencies. As far as i can tell, the `wantedBy` is already part of the package?

The only session you're realistically going to be using xwayland-satellite in is niri. Today, niri supports managing the X11 sockets and passing them to xwayland-satellite and starting it on-demand. For such a setup, we probably don't want to install xwayland-satellite with systemd at all (don't put in `systemd.packages`). In fact, we don't need to install xwayland-satellite in global path either: it should be given to niri through its config (which isn't easily done in nixpkgs, but [i maintain a config mapping with this option exposed](https://github.com/sodiboo/niri-flake/blob/main/docs.md#programsnirisettingsxwayland-satellitepath)). Niri doesn't need this module.

For other sessions, this module doesn't actually seem to configure xwayland-satellite fully. Xwayland-satellite needs you to set the `DISPLAY` environment variable manually. This module doesn't do that (nor is there a good way to do it generically). So, i think if we want to support xwayland-satellite on *other sessions than niri*, it might be a better idea to implement it as an option for that specific session? Rather than as a global option that will start a redundant unused Xwayland-satellite process in niri (and sessions with regular Xwayland rootless support).
