From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: fix Qt plugin path lookup
Date: Sun, 08 Nov 2026 11:27:11 +0000
Message-ID: <584621.c6720903282@nixpkgs.nixlore.dev>
In-Reply-To: <584621@nixpkgs.nixlore.dev>
References: <584621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584621#issuecomment-6720903282
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the very thorough testing @swsammy — I adopted your suggested change in 32eda05cc:

- Added `plasmaSupport ? false` (default) around the Plasma/Breeze plugin paths and packages.
- Dropped `qtwayland` and the `NIXPKGS_QT6_QML_IMPORT_PATH` entry; the platform and xdg-shell plugins come from `qtbase`.
- Added `stdenv.cc.cc.lib` under `plasmaSupport` so the KDE libraries get the libstdc++ they were built with.

The default `brave` dependency closure is unchanged from `master` (identical 378 store paths), and the `plasmaSupport = true` variant builds and starts for both packages on x86_64-linux. If you have a chance to re-run your KWin test against 32eda05cc, that would be very helpful.
