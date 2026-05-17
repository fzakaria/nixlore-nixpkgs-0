From: "tonyfinn" <tonyfinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: Adding a swatch group breaks the palette docker (Krita 6.0.0)
Date: Sun, 17 May 2026 02:00:14 +0000
Message-ID: <511894.c4468834833@nixpkgs.nixlore.dev>
In-Reply-To: <511894@nixpkgs.nixlore.dev>
References: <511894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511894#issuecomment-4468834833
X-GitHub-Login: tonyfinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I did some poking, and what I've found on some of the weirdness running the AppImage on my system.

XDG_DATA_DIRS is set to a bunch of `/share` directories from different packages installed on your nix system, and lastly to `/run/current-system/sw/share`

Krita searches the PWD and the XDG dirs for action files, so Krita will see it's actions provided in the AppImage, but also the one from any Krita installed on the host system. So when I removed Krita from my nix config that got rid of the `NOT COOL: Duplicated action name from xml data:` error. It can also be worked around by setting `XDG_DATA_DIRS=$(mktemp -d)`, which is basically the search path equivalent of the single directory `XDG_DATA_HOME` in the command you shared earlier.

The actual failure to start up is caused by failing to load libqsqlite.so because of `    110203:     /nix/store/244my2zgxwabmj007911x6rj6g4095c5-qtbase-6.10.2/lib/qt-6/plugins/sqldrivers/libqsqlite.so: error: symbol lookup error: undefined symbol: _ZN14QObjectPrivateC2E16QtPrivate_6_10_2, version Qt_6_PRIVATE_API (fatal)`

As far as I can tell this is again because `appimage-run` is letting the host nixos system leak into the appimage-run environment and it's looking at the `libqsqlite` from there first before the one embedded in the app image. Presumably if you don't have a libqsqlite installed then you don't get that error? But as far as I can tell it's part of qtbase which would mean you would need to not have qt in your systemPackages at all.

Anyway, either way the error can be worked around by also setting QT_PLUGIN_PATH=$(mktemp -d) before running appimage-run.

So with that I get a palette docker that's differently broken to the way it's broken in the nixpkgs build.

There should be 5 rows in the ungrouped section (there's 4 that work and the fifth has space allocated but isn't rendering), and there should be 3 rows under the "extra group" heading but they're either not rendered or there there.

https://github.com/user-attachments/assets/8fd71905-5b0e-4df4-9c4e-51bffa43ce74

This is less bad than the nixpkgs build (you can still use all but 1 row of the default group, rather than no palettes at all), but still broken I think.
