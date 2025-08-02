From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/59] qcachegrind: drop
Date: Sat, 02 Aug 2025 07:02:38 +0000
Message-ID: <430298.patch.051cea054811@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/051cea054811b987d5091d2e209662004a4c3750
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on old Qt5 version of kcachegrind, which itself is getting dropped.
---
 .../tools/analysis/qcachegrind/default.nix    | 66 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 1 insertion(+), 68 deletions(-)
 delete mode 100644 pkgs/development/tools/analysis/qcachegrind/default.nix

diff --git a/pkgs/development/tools/analysis/qcachegrind/default.nix b/pkgs/development/tools/analysis/qcachegrind/default.nix
deleted file mode 100644
index b8bda7488a40..000000000000
--- a/pkgs/development/tools/analysis/qcachegrind/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  qmake,
-  qtbase,
-  perl,
-  php,
-  kcachegrind,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation {
-  pname = "qcachegrind";
-  version = kcachegrind.version;
-
-  src = kcachegrind.src;
-
-  buildInputs = [
-    qtbase
-    perl
-    php
-  ];
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  dontWrapQtApps = true;
-
-  postInstall = ''
-    mkdir -p $out/bin
-    cp -p converters/dprof2calltree $out/bin/dprof2calltree
-    cp -p converters/memprof2calltree $out/bin/memprof2calltree
-    cp -p converters/op2calltree $out/bin/op2calltree
-    cp -p converters/pprof2calltree $out/bin/pprof2calltree
-    chmod -R +x $out/bin/
-  ''
-  + (
-    if stdenv.hostPlatform.isDarwin then
-      ''
-        mkdir -p $out/Applications
-        cp cgview/cgview.app/Contents/MacOS/cgview $out/bin
-        cp -a qcachegrind/qcachegrind.app $out/Applications
-      ''
-    else
-      ''
-        install qcachegrind/qcachegrind cgview/cgview -t "$out/bin"
-        install -Dm644 qcachegrind/qcachegrind.desktop -t "$out/share/applications"
-        install -Dm644 kcachegrind/32-apps-kcachegrind.png "$out/share/icons/hicolor/32x32/apps/kcachegrind.png"
-        install -Dm644 kcachegrind/48-apps-kcachegrind.png "$out/share/icons/hicolor/48x48/apps/kcachegrind.png"
-      ''
-  );
-
-  preFixup = ''
-    wrapQtApp "$out/bin/qcachegrind"
-  '';
-
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Qt GUI to visualize profiling data";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ periklis ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ef67b6f9b243..b25fd55b9371 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1739,6 +1739,7 @@ mapAliases {
   ### Q ###
 
   qbittorrent-qt5 = throw "'qbittorrent-qt5' has been removed as qBittorrent 5 dropped support for Qt 5. Please use 'qbittorrent'"; # Added 2024-09-30
+  qcachegrind = throw "'qcachegrind' has been removed, as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
   qcsxcad = throw "'qcsxcad' has been renamed to/replaced by 'libsForQt5.qcsxcad'"; # Converted to throw 2024-10-17
   qflipper = qFlipper; # Added 2022-02-11
   qnial = throw "'qnial' has been removed due to failing to build and being unmaintained"; # Added 2025-06-26
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 372f34fb8282..72458ea3807a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7455,8 +7455,6 @@ with pkgs;
     };
   });
 
-  qcachegrind = libsForQt5.callPackage ../development/tools/analysis/qcachegrind { };
-
   vcpkg-tool-unwrapped = vcpkg-tool.override { doWrap = false; };
 
   whatstyle = callPackage ../development/tools/misc/whatstyle {
