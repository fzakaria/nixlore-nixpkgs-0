From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic-games-launcher: init at 0.121.0
Date: Tue, 24 Nov 2026 00:53:24 +0000
Message-ID: <574139.c7118540582@nixpkgs.nixlore.dev>
In-Reply-To: <574139@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139#issuecomment-7118540582
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The appimage is back. Please update to the latest and we'll get this merged.

Now updated to 0.121.0, with the PR description itself.

Since we now had a choice between the AppImage and the `.deb`, I looked into which one to use. I couldn't find clear guidance in the docs, but I found two examples in nixpkgs' history, both moving from the AppImage to the `.deb`:
- `keeweb` (2fa50dd0cc9d, #210556): "The dependency is separated, and in this way, nss can be independently specified"
- `cider-2` (30e1ccbf43d1, #427005)

The `.deb` only ships Epic's binary, `libEOSSDK` and the desktop file/icons, without the bundled Ubuntu libraries, so all libraries come from nixpkgs without having to strip them. As a result it's half the size (96 MB vs 192 MB).

Also, since 0.121.0 the launcher no longer always enables WoW64 by itself, so I now set `PROTON_USE_WOW64` (see the PR description); it can be overridden through `extraEnv`.

> When I tried the app image version(before they changed to `.deb`) of this nix package few days ago, I got random crashes and epic games completely closed multiple times.

It didn't happen to me, could you try again now, with the latest version?
