From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v4l-utils: fix cross-compilation
Date: Thu, 31 Jul 2025 17:10:13 +0000
Message-ID: <429900.patch.067bdc6b9d7a@nixpkgs.nixlore.dev>
In-Reply-To: <429900@nixpkgs.nixlore.dev>
References: <429900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429900/commits/067bdc6b9d7a79d4ea99d64a620a6c2d11597586
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/os-specific/linux/v4l-utils/default.nix | 22 ++++++++++++++------
 pkgs/top-level/all-packages.nix              |  2 +-
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/v4l-utils/default.nix b/pkgs/os-specific/linux/v4l-utils/default.nix
index 5518fe5d64b5..beaaeaffdd0f 100644
--- a/pkgs/os-specific/linux/v4l-utils/default.nix
+++ b/pkgs/os-specific/linux/v4l-utils/default.nix
@@ -19,10 +19,10 @@
   withUtils ? true,
   withGUI ? true,
   alsa-lib,
-  qt5compat,
-  qtbase,
   libGLU,
-  wrapQtAppsHook,
+  qt6Packages,
+  linuxHeaders,
+  buildPackages,
 }:
 
 # See libv4l in all-packages.nix for the libs only (overrides alsa, QT)
@@ -66,6 +66,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isGnu [
     (lib.mesonOption "gconvsysdir" "${glibc.out}/lib/gconv")
+  ]
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    # BPF support fail to cross compile, unable to find `linux/lirc.h`
+    (lib.mesonOption "bpf" "disabled")
   ];
 
   postFixup = ''
@@ -82,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     udevCheckHook
   ]
-  ++ lib.optional withQt wrapQtAppsHook;
+  ++ lib.optional withQt qt6Packages.wrapQtAppsHook;
 
   buildInputs = [
     json_c
@@ -93,8 +97,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (!stdenv.hostPlatform.isGnu) argp-standalone
   ++ lib.optionals withQt [
     alsa-lib
-    qt5compat
-    qtbase
+    qt6Packages.qt5compat
+    qt6Packages.qtbase
     libGLU
   ];
 
@@ -115,6 +119,12 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "get_option('datadir') / 'locale'" "get_option('localedir')"
   '';
 
+  # Meson unable to find moc/uic/rcc in case of cross-compilation
+  # https://github.com/mesonbuild/meson/issues/13018
+  preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+    export PATH=${buildPackages.qt6Packages.qtbase}/libexec:$PATH
+  '';
+
   enableParallelBuilding = true;
 
   doInstallCheck = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index affa0ae81764..c43d4a99f1b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11391,7 +11391,7 @@ with pkgs;
     translateManpages = false;
   };
 
-  v4l-utils = qt6.callPackage ../os-specific/linux/v4l-utils { };
+  v4l-utils = callPackage ../os-specific/linux/v4l-utils { };
 
   windows = callPackages ../os-specific/windows { };
 
