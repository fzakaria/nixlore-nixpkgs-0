From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] various: (partially) migrate pkgs/applications/audio to by-name/
Date: Sun, 19 Oct 2025 20:00:25 +0000
Message-ID: <453254.c3419916137@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254#issuecomment-3419916137
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally think this is ready to review! Of what's feasible to move, the following Qt5 packages are still left. Mostly these are because they pull in `mkDerivation` directly inside of the package, which I can't figure out how to migrate without rebuilds.

- applications/audio/mellowplayer
- applications/audio/iannix
- applications/audio/playbar2
- applications/audio/projectm_3
- applications/audio/carla
- applications/audio/dfasma
- applications/audio/munt/mt32emu-qt.nix
- applications/audio/jackmix
- applications/audio/pragha
- applications/audio/qjackctl
- applications/audio/qmidinet
- applications/audio/qsampler
- applications/audio/sayonara
- applications/audio/sfxr-qt
- applications/audio/traverso
- applications/audio/synthv1
- applications/audio/jack-autoconnect
- applications/audio/muse

Found with `grep -P "(?<=libsForQt5.callPackage ../)applications/audio/.+(?= { })" pkgs/top-level/all-packages.nix --only-matching`

plus
- applications/audio/hqplayer-desktop
- applications/audio/mixxx

using the same grep with qt6Packages.callPackage instead. (there's a few others outside of these two groups, but are mostly in other package sets, or other ones I struggled with moving correctly)

This is my first treewide, so hopefully I did this right!
