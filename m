From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] octaveFull: upgrade to Qt6
Date: Thu, 17 Sep 2026 12:05:45 +0000
Message-ID: <564194.patch.a69a2642664b@nixpkgs.nixlore.dev>
In-Reply-To: <564194@nixpkgs.nixlore.dev>
References: <564194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564194/commits/a69a2642664b72ac87ebe7869a5d5f1909957717
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/octave/default.nix           | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
index d14246ef6df8..ead5284f6bde 100644
--- a/pkgs/development/interpreters/octave/default.nix
+++ b/pkgs/development/interpreters/octave/default.nix
@@ -55,7 +55,7 @@
   callPackage,
   # - Build Octave Qt GUI:
   enableQt ? false,
-  libsForQt5,
+  qt6Packages,
   libiconv,
 }:
 
@@ -140,9 +140,10 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ]
   ++ lib.optionals enableQt [
-    libsForQt5.qtbase
-    libsForQt5.qtsvg
-    libsForQt5.qscintilla
+    qt6Packages.qtbase
+    qt6Packages.qtsvg
+    qt6Packages.qt5compat
+    qt6Packages.qscintilla
   ]
   ++ lib.optionals enableJava [
     jdk
@@ -165,9 +166,8 @@ stdenv.mkDerivation (finalAttrs: {
     texinfo
   ]
   ++ lib.optionals enableQt [
-    libsForQt5.wrapQtAppsHook
-    libsForQt5.qtscript
-    libsForQt5.qttools
+    qt6Packages.wrapQtAppsHook
+    qt6Packages.qttools
   ];
 
   doCheck = !stdenv.hostPlatform.isDarwin;
@@ -186,6 +186,12 @@ stdenv.mkDerivation (finalAttrs: {
       F77_INTEGER_8_FLAG = "-fdefault-integer-8";
     };
 
+  # Otherwise `qhelpgenerator` executable is not detected, and Qt support is
+  # not enabled.
+  preConfigure = ''
+    export PATH="$PATH:${qt6Packages.qttools}/libexec"
+  '';
+
   configureFlags = [
     "--with-blas=blas"
     "--with-lapack=lapack"
@@ -193,7 +199,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals enableReadline [ "--enable-readline" ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--with-x=no" ]
-  ++ lib.optionals enableQt [ "--with-qt=5" ];
+  ++ lib.optionals enableQt [ "--with-qt=6" ];
 
   # Keep a copy of the octave tests detailed results in the output
   # derivation, because someone may care
