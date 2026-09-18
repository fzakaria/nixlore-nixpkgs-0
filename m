From: "Anne Jan Brouwer" <brouwer@annejan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qtpass: build with Qt 6
Date: Fri, 18 Sep 2026 22:13:45 +0000
Message-ID: <564728.patch.91067078cb42@nixpkgs.nixlore.dev>
In-Reply-To: <564728@nixpkgs.nixlore.dev>
References: <564728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564728/commits/91067078cb42b1be8237d91763c862f2519298f4
X-GitHub-Login: annejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libsForQt5 -> qt6Packages. 1.8.x still compiles against Qt 5.15 but is
developed and released on Qt 6, and 2.0 will require it. qtpass.pri looks
for lrelease and lupdate next to qmake, where nixpkgs does not put them,
so both are passed explicitly (the Qt 5 hook used to set QMAKE_LRELEASE).
main.pro installs the desktop file, metainfo and icons itself since 1.8.0,
leaving only the man page for postInstall; --replace -> --replace-fail.

Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01JuQsrHonihp1nARE7bzstc
---
 pkgs/by-name/qt/qtpass/package.nix | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/qt/qtpass/package.nix b/pkgs/by-name/qt/qtpass/package.nix
index 2ad121bb7e6b..9a8dad288945 100644
--- a/pkgs/by-name/qt/qtpass/package.nix
+++ b/pkgs/by-name/qt/qtpass/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   fetchFromGitHub,
   lib,
-  libsForQt5,
+  qt6Packages,
   git,
   gnupg,
   pass,
@@ -24,27 +24,31 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/qtpass.cpp \
-      --replace "/usr/bin/qrencode" "${qrencode}/bin/qrencode"
+      --replace-fail "/usr/bin/qrencode" "${qrencode}/bin/qrencode"
   '';
 
   buildInputs = [
     git
     gnupg
     pass
-    libsForQt5.qtbase
-    libsForQt5.qtsvg
+    qt6Packages.qtbase
+    qt6Packages.qtsvg
   ];
 
   nativeBuildInputs = [
-    libsForQt5.qmake
-    libsForQt5.qttools
-    libsForQt5.wrapQtAppsHook
     makeWrapper
-  ];
+  ]
+  ++ (with qt6Packages; [
+    qmake
+    qttools
+    wrapQtAppsHook
+  ]);
 
   qmakeFlags = [
-    # setup hook only sets QMAKE_LRELEASE, set QMAKE_LUPDATE too:
-    "QMAKE_LUPDATE=${libsForQt5.qttools.dev}/bin/lupdate"
+    # qtpass.pri expects lrelease/lupdate next to qmake ($$[QT_INSTALL_BINS]);
+    # in nixpkgs they live in qttools, and the build runs both.
+    "QMAKE_LRELEASE=${lib.getDev qt6Packages.qttools}/bin/lrelease"
+    "QMAKE_LUPDATE=${lib.getDev qt6Packages.qttools}/bin/lupdate"
   ];
 
   qtWrapperArgs = [
@@ -66,9 +70,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # main.pro installs the binary, desktop file, metainfo and icons since
+  # 1.8.0; the man page is the one thing it leaves out.
   postInstall = ''
-    install -D qtpass.desktop -t $out/share/applications
-    install -D artwork/icon.svg $out/share/icons/hicolor/scalable/apps/qtpass-icon.svg
     install -D qtpass.1 -t $out/share/man/man1
   '';
 
