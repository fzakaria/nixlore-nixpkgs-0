From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_runelite_2.7.2_=E2=86=92_2.8.0?=
Date: Sat, 05 Sep 2026 07:24:29 +0000
Message-ID: <560030.c5550271274@nixpkgs.nixlore.dev>
In-Reply-To: <560030@nixpkgs.nixlore.dev>
References: <560030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560030#issuecomment-5550271274
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The launcher vs. client split adds some confusion here. In the separate jagex-launcher PR (#547255), it pulls down its own RuneLite.AppImage (the 2.8.0 launcher, distinct from the 1.12.38 client) into ~/.local/share/Jagex Launcher/games/runelite/ if it doesn't already exist.

My understanding is that standalone runelite only works for legacy accounts without Jagex Account integration.

Since the Jagex Launcher handles login and launches the client from that hardcoded path, letting it fetch an arbitrary AppImage outside the Nix store isn't ideal. It would be much cleaner if we could redirect that path or symlink our packaged runelite
