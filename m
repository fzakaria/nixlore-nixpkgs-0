From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] goldendict: drop, use goldendict-ng instead
Date: Sun, 26 Apr 2026 19:19:47 +0000
Message-ID: <513769.patch.4eb35b3ae0fc@nixpkgs.nixlore.dev>
In-Reply-To: <513769@nixpkgs.nixlore.dev>
References: <513769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513769/commits/4eb35b3ae0fc8d741cd706bcf94ae67426b03037
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xiaoyifang/goldendict-ng
---
 .../0001-dont-check-for-updates.patch         |  49 --------
 .../goldendict/0001-dont-use-maclibs.patch    |  62 ----------
 pkgs/applications/misc/goldendict/default.nix | 116 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 1 insertion(+), 229 deletions(-)
 delete mode 100644 pkgs/applications/misc/goldendict/0001-dont-check-for-updates.patch
 delete mode 100644 pkgs/applications/misc/goldendict/0001-dont-use-maclibs.patch
 delete mode 100644 pkgs/applications/misc/goldendict/default.nix

diff --git a/pkgs/applications/misc/goldendict/0001-dont-check-for-updates.patch b/pkgs/applications/misc/goldendict/0001-dont-check-for-updates.patch
deleted file mode 100644
index 31c7a6382292..000000000000
--- a/pkgs/applications/misc/goldendict/0001-dont-check-for-updates.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-diff --git i/config.cc w/config.cc
-index 04b63f5..7a453d9 100644
---- i/config.cc
-+++ w/config.cc
-@@ -182,7 +182,7 @@ Preferences::Preferences():
-   pronounceOnLoadPopup( false ),
-   useInternalPlayer( InternalPlayerBackend::anyAvailable() ),
-   internalPlayerBackend( InternalPlayerBackend::defaultBackend() ),
--  checkForNewReleases( true ),
-+  checkForNewReleases( false ),
-   disallowContentFromOtherSites( false ),
-   enableWebPlugins( false ),
-   hideGoldenDictHeader( false ),
-@@ -867,8 +867,8 @@ Class load() THROW_SPEC( exError )
-       c.preferences.proxyServer.systemProxyPassword = proxy.namedItem( "systemProxyPassword" ).toElement().text();
-     }
- 
--    if ( !preferences.namedItem( "checkForNewReleases" ).isNull() )
--      c.preferences.checkForNewReleases = ( preferences.namedItem( "checkForNewReleases" ).toElement().text() == "1" );
-+    //if ( !preferences.namedItem( "checkForNewReleases" ).isNull() )
-+    //  c.preferences.checkForNewReleases = ( preferences.namedItem( "checkForNewReleases" ).toElement().text() == "1" );
- 
-     if ( !preferences.namedItem( "disallowContentFromOtherSites" ).isNull() )
-       c.preferences.disallowContentFromOtherSites = ( preferences.namedItem( "disallowContentFromOtherSites" ).toElement().text() == "1" );
-@@ -1819,9 +1819,9 @@ void save( Class const & c ) THROW_SPEC( exError )
-       proxy.appendChild( opt );
-     }
- 
--    opt = dd.createElement( "checkForNewReleases" );
--    opt.appendChild( dd.createTextNode( c.preferences.checkForNewReleases ? "1" : "0" ) );
--    preferences.appendChild( opt );
-+    //opt = dd.createElement( "checkForNewReleases" );
-+    //opt.appendChild( dd.createTextNode( c.preferences.checkForNewReleases ? "1" : "0" ) );
-+    //preferences.appendChild( opt );
- 
-     opt = dd.createElement( "disallowContentFromOtherSites" );
-     opt.appendChild( dd.createTextNode( c.preferences.disallowContentFromOtherSites ? "1" : "0" ) );
-diff --git i/preferences.cc w/preferences.cc
-index 72c3147..7e48f00 100644
---- i/preferences.cc
-+++ w/preferences.cc
-@@ -314,6 +314,7 @@ Preferences::Preferences( QWidget * parent, Config::Class & cfg_ ):
-            this, SLOT( customProxyToggled( bool ) ) );
- 
-   ui.checkForNewReleases->setChecked( p.checkForNewReleases );
-+  ui.checkForNewReleases->setEnabled( false );
-   ui.disallowContentFromOtherSites->setChecked( p.disallowContentFromOtherSites );
-   ui.enableWebPlugins->setChecked( p.enableWebPlugins );
-   ui.hideGoldenDictHeader->setChecked( p.hideGoldenDictHeader );
diff --git a/pkgs/applications/misc/goldendict/0001-dont-use-maclibs.patch b/pkgs/applications/misc/goldendict/0001-dont-use-maclibs.patch
deleted file mode 100644
index 7a5ca0f7f3c8..000000000000
--- a/pkgs/applications/misc/goldendict/0001-dont-use-maclibs.patch
+++ /dev/null
@@ -1,62 +0,0 @@
-diff --git i/goldendict.pro w/goldendict.pro
-index 4a4a3094..082b728f 100644
---- i/goldendict.pro
-+++ w/goldendict.pro
-@@ -212,22 +212,19 @@ mac {
-         -llzo2
-     !CONFIG( no_ffmpeg_player ) {
-         LIBS += -lao \
--            -lswresample-gd \
--            -lavutil-gd \
--            -lavformat-gd \
--            -lavcodec-gd
-+            -lswresample \
-+            -lavutil \
-+            -lavformat \
-+            -lavcodec
-     }
--    INCLUDEPATH = $${PWD}/maclibs/include
--    LIBS += -L$${PWD}/maclibs/lib -framework AppKit -framework Carbon
-+    LIBS += -framework AppKit -framework Carbon
-     OBJECTIVE_SOURCES += lionsupport.mm \
-                          machotkeywrapper.mm \
-                          macmouseover.mm \
-                          speechclient_mac.mm
-     ICON = icons/macicon.icns
-     QMAKE_INFO_PLIST = myInfo.plist
--    QMAKE_POST_LINK = mkdir -p GoldenDict.app/Contents/Frameworks & \
--                      cp -nR $${PWD}/maclibs/lib/ GoldenDict.app/Contents/Frameworks/ & \
--                      mkdir -p GoldenDict.app/Contents/MacOS/locale & \
-+    QMAKE_POST_LINK = mkdir -p GoldenDict.app/Contents/MacOS/locale & \
-                       cp -R locale/*.qm GoldenDict.app/Contents/MacOS/locale/ & \
-                       mkdir -p GoldenDict.app/Contents/MacOS/help & \
-                       cp -R $${PWD}/help/*.qch GoldenDict.app/Contents/MacOS/help/
-@@ -235,15 +232,6 @@ mac {
-     CONFIG += zim_support
-     !CONFIG( no_chinese_conversion_support ) {
-         CONFIG += chinese_conversion_support
--        CONFIG( x86 ) {
--            QMAKE_POST_LINK += & mkdir -p GoldenDict.app/Contents/MacOS/opencc & \
--                                 cp -R $${PWD}/opencc/*.json GoldenDict.app/Contents/MacOS/opencc/ & \
--                                 cp -R $${PWD}/opencc/*.ocd GoldenDict.app/Contents/MacOS/opencc/
--        } else {
--            QMAKE_POST_LINK += & mkdir -p GoldenDict.app/Contents/MacOS/opencc & \
--                                 cp -R $${PWD}/opencc/x64/*.json GoldenDict.app/Contents/MacOS/opencc/ & \
--                                 cp -R $${PWD}/opencc/x64/*.ocd GoldenDict.app/Contents/MacOS/opencc/
--        }
-     }
- }
- DEFINES += PROGRAM_VERSION=\\\"$$VERSION\\\"
-diff --git i/tiff.cc w/tiff.cc
-index e3cb8bf5..95dd812f 100644
---- i/tiff.cc
-+++ w/tiff.cc
-@@ -5,7 +5,7 @@
- 
- #include "tiff.hh"
- 
--#if defined (Q_OS_MAC) || defined (Q_OS_WIN)
-+#if defined (Q_OS_WIN)
- #include "tiff/tiff.h"
- #include "tiff/tiffio.h"
- #else
diff --git a/pkgs/applications/misc/goldendict/default.nix b/pkgs/applications/misc/goldendict/default.nix
deleted file mode 100644
index 06cff3872060..000000000000
--- a/pkgs/applications/misc/goldendict/default.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  libxtst,
-  libvorbis,
-  hunspell,
-  lzo,
-  xz,
-  bzip2,
-  libiconv,
-  qtbase,
-  qtsvg,
-  qtwebkit,
-  qtx11extras,
-  qttools,
-  qmake,
-  wrapQtAppsHook,
-  wrapGAppsHook3,
-  withCC ? true,
-  opencc,
-  withEpwing ? true,
-  libeb,
-  withExtraTiff ? true,
-  libtiff,
-  withFFmpeg ? true,
-  libao,
-  ffmpeg,
-  withMultimedia ? true,
-  withZim ? true,
-  zstd,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "goldendict";
-  version = "1.5.0";
-
-  src = fetchFromGitHub {
-    owner = "goldendict";
-    repo = "goldendict";
-    rev = version;
-    hash = "sha256-80o8y+mbzpyMQYUGHYs/zgQT23nLVCs7Jcr8FbbXn8M=";
-  };
-
-  patches = [
-    ./0001-dont-check-for-updates.patch
-    ./0001-dont-use-maclibs.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace goldendict.pro \
-      --replace "hunspell-1.6.1" "hunspell-${lib.versions.majorMinor hunspell.version}" \
-      --replace "opencc.2" "opencc"
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    qmake
-    wrapQtAppsHook
-    wrapGAppsHook3
-  ];
-  buildInputs = [
-    qtbase
-    qtsvg
-    qtwebkit
-    qttools
-    libvorbis
-    hunspell
-    xz
-    lzo
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    qtx11extras
-    libxtst
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    bzip2
-    libiconv
-  ]
-  ++ lib.optional withCC opencc
-  ++ lib.optional withEpwing libeb
-  ++ lib.optional withExtraTiff libtiff
-  ++ lib.optionals withFFmpeg [
-    libao
-    ffmpeg
-  ]
-  ++ lib.optional withZim zstd;
-
-  qmakeFlags = [
-    "goldendict.pro"
-    (lib.optional withCC "CONFIG+=chinese_conversion_support")
-    (lib.optional (!withCC) "CONFIG+=no_chinese_conversion_support")
-    (lib.optional (!withEpwing) "CONFIG+=no_epwing_support")
-    (lib.optional (!withExtraTiff) "CONFIG+=no_extra_tiff_handler")
-    (lib.optional (!withFFmpeg) "CONFIG+=no_ffmpeg_player")
-    (lib.optional (!withMultimedia) "CONFIG+=no_qtmultimedia_player")
-    (lib.optional withZim "CONFIG+=zim_support")
-  ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    mv GoldenDict.app $out/Applications
-  '';
-
-  meta = {
-    homepage = "http://goldendict.org/";
-    description = "Feature-rich dictionary lookup program";
-    platforms = with lib.platforms; linux ++ darwin;
-    mainProgram = "goldendict";
-    maintainers = with lib.maintainers; [
-      sikmir
-    ];
-    license = lib.licenses.gpl3Plus;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 297dfa6b997a..dd1d5d364ab5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -890,6 +890,7 @@ mapAliases {
   godot_4-export-templates = throw "'godot_4-export-templates' has been renamed to/replaced by 'godot_4-export-templates-bin'"; # Converted to throw 2025-10-27
   godot_4_3-export-templates = throw "'godot_4_3-export-templates' has been renamed to/replaced by 'godot_4_3-export-templates-bin'"; # Converted to throw 2025-10-27
   godot_4_4-export-templates = throw "'godot_4_4-export-templates' has been renamed to/replaced by 'godot_4_4-export-templates-bin'"; # Converted to throw 2025-10-27
+  goldendict = throw "'goldendict' has been removed as upstream goldendict/goldendict is unmaintained and depends on deprecated qtwebkit; use the actively-developed Qt6 fork 'goldendict-ng' instead"; # Added 2026-04-26
   goldwarden = throw "'goldwarden' has been removed, as it no longer works with new Bitwarden versions and is abandoned upstream"; # Added 2025-09-16
   goocanvas2 = warnAlias "'goocanvas2' has been renamed to goocanvas_2" goocanvas_2; # Added 2026-01-17
   goocanvas3 = warnAlias "'goocanvas3' has been renamed to goocanvas_3" goocanvas_3; # Added 2026-01-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 856696ca4ea5..ced30be328bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9311,8 +9311,6 @@ with pkgs;
   };
   gnuradioPackages = recurseIntoAttrs gnuradio.pkgs;
 
-  goldendict = libsForQt5.callPackage ../applications/misc/goldendict { };
-
   inherit (ocamlPackages) google-drive-ocamlfuse;
 
   gqrx-portaudio = gqrx.override {
