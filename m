From: "SUBHAM-ROY" <SUBHAM-ROY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-modernclock: init at 0.2.0-unstable-2024-03-07
Date: Fri, 11 Sep 2026 08:01:36 +0000
Message-ID: <556913.c5631337704@nixpkgs.nixlore.dev>
In-Reply-To: <556913@nixpkgs.nixlore.dev>
References: <556913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556913#issuecomment-5631337704
X-GitHub-Login: SUBHAM-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough — dug into this properly now.

So `kpackagetool6` only knows `KPackage/Generic` built in. Everything else (including `Plasma/Applet`) is a plugin from `kf6/packagestructure` that it finds through [`QCoreApplication::libraryPaths()`](https://doc.qt.io/qt-6/qcoreapplication.html#libraryPaths). The `Plasma/Applet` one ships in libplasma, not kpackage. And nothing in our qt hooks puts our inputs on build time `QT_PLUGIN_PATH`, so without the export the structure is just invisible and install fails hard with `Could not load package structure Plasma/Applet`.

The kwin ones work without it because of [`derive-plugin-load-path-from-PATH.patch`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-6/modules/qtbase/derive-plugin-load-path-from-PATH.patch) — qt derives plugin dirs from `PATH`, and kwin has a `bin/` output so it lands on `PATH`. libplasma has no `bin/` (only `lib/` + `share/`), so nothing gets derived. Checked both ways with `kpackagetool6 --list-types` in test builds.

So not a wiring mistake on our side, just how these pieces fit together. Happy to keep the export, or switch to plain `cp` like the other plasmoids if you prefer — let me know ?

Honestly though, after this whole chain, I am more inclined to a simple `cp` here, like most plasmoids are doing ([kurve](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ku/kurve/package.nix), [fokus](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/fo/fokus/package.nix), [plasmusic-toolbar](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pl/plasmusic-toolbar/package.nix))
