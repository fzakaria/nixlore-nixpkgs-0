From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] foxtrotgps: drop
Date: Thu, 23 Jul 2026 14:52:37 +0000
Message-ID: <544888.patch.e32d4829f4f3@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/e32d4829f4f3637d3a954ece1a4230e9418eab03
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

foxtrotgps has a hard dependency on libglade, which has been untouched
upstream since January 2010 and is being removed from Nixpkgs. its last
dedicated maintenance in Nixpkgs other than compiler upgrade fixes and
treewides seems to have been in 2021, so this is probably okay to drop.
---
 pkgs/by-name/fo/foxtrotgps/package.nix | 100 -------------------------
 pkgs/top-level/aliases.nix             |   1 +
 2 files changed, 1 insertion(+), 100 deletions(-)
 delete mode 100644 pkgs/by-name/fo/foxtrotgps/package.nix

diff --git a/pkgs/by-name/fo/foxtrotgps/package.nix b/pkgs/by-name/fo/foxtrotgps/package.nix
deleted file mode 100644
index 67cc8111f2d1..000000000000
--- a/pkgs/by-name/fo/foxtrotgps/package.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchbzr,
-  autoreconfHook,
-  texinfo,
-  help2man,
-  imagemagick,
-  pkg-config,
-  curl,
-  gnome2,
-  gpsd,
-  gtk2,
-  wrapGAppsHook3,
-  intltool,
-  libexif,
-  python3Packages,
-  sqlite,
-}:
-
-let
-  srcs = {
-    foxtrot = fetchbzr {
-      url = "lp:foxtrotgps";
-      rev = "331";
-      sha256 = "sha256-/kJv6a3MzAzzwIl98Mqi7jrUJC1kDvouigf9kGtv868=";
-    };
-    screenshots = fetchbzr {
-      url = "lp:foxtrotgps/screenshots";
-      rev = "2";
-      sha256 = "1sgysn3dhfhrv7rj7wf8f2119vmhc1s1zzsp4r3nlrr45d20wmsv";
-    };
-  };
-in
-stdenv.mkDerivation {
-  pname = "foxtrotgps";
-  version = "1.2.2+331";
-
-  # Pull directly from bzr because gpsd API version 9 is not supported on latest release
-  src = srcs.foxtrot;
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-    texinfo
-    help2man
-    imagemagick
-    wrapGAppsHook3
-    intltool
-  ];
-
-  buildInputs = [
-    curl.dev
-    gnome2.libglade.dev
-    gpsd
-    gtk2.dev
-    libexif
-    sqlite.dev
-    (python3Packages.python.withPackages (
-      pythonPackages: with python3Packages; [
-        beautifulsoup4
-        feedparser
-        sqlalchemy
-      ]
-    ))
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-
-  postUnpack = ''
-    cp -R ${srcs.screenshots} $sourceRoot/doc/screenshots
-    chmod -R u+w $sourceRoot/doc/screenshots
-  '';
-
-  # Remove when foxtrotgps supports gpsd 3.23.1
-  # Patch for compatibility with gpsd 3.23.1. This was added for foxtrotgps
-  # 1.2.2+331. The command can be removed if the build of a newer version
-  # succeeds without it.
-  postPatch = ''
-    substituteInPlace src/gps_functions.c --replace "STATUS_NO_FIX" "STATUS_UNK"
-  '';
-
-  preConfigure = ''
-    intltoolize --automake --copy --force
-  '';
-
-  meta = {
-    description = "GPS/GIS application optimized for small screens";
-    longDescription = ''
-      An easy to use, free & open-source GPS/GIS application that works well on
-      small screens, and is especially suited to touch input. It spun off of
-      tangoGPS in 2010 with a focus on cooperation and fostering community
-      innovation.
-    '';
-    homepage = "https://www.foxtrotgps.org/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ wucke13 ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index aa3f08cde525..211ae4dc5f99 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -886,6 +886,7 @@ mapAliases {
   ); # Converted to warning 2025-10-28
   forge = throw "forge was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
   forgejo-actions-runner = throw "'forgejo-actions-runner' has been renamed to/replaced by 'forgejo-runner'"; # Converted to throw 2025-10-27
+  foxtrotgps = throw "'foxtrotgps' has been removed as it depended on the deprecated GTK2 engine and the archive GNOME 2 libglade."; # Added 2026-07-23
   fped = throw "'fped' has been removed, as it is unmaintained upstream and depends on GTK 2. Consider using 'kicad' instead."; # Added 2026-05-22
   fractal-next = throw "'fractal-next' has been renamed to/replaced by 'fractal'"; # Converted to throw 2025-10-27
   framac = warnAlias "'framac' has been renamed to 'frama-c'" frama-c; # Added 2026-04-24
