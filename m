From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tuxclocker: 1.5.1 -> 1.5.1-unstable-2026-08-19
Date: Fri, 29 May 2026 14:26:14 +0000
Message-ID: <525599.patch.5172f205ffa5@nixpkgs.nixlore.dev>
In-Reply-To: <525599@nixpkgs.nixlore.dev>
References: <525599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525599/commits/5172f205ffa5615d377e60206211f40146dd6673
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tuxclocker/default.nix | 24 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  4 ++--
 2 files changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/misc/tuxclocker/default.nix b/pkgs/applications/misc/tuxclocker/default.nix
index 9058eb147568..2b8be84d903e 100644
--- a/pkgs/applications/misc/tuxclocker/default.nix
+++ b/pkgs/applications/misc/tuxclocker/default.nix
@@ -9,23 +9,22 @@
   ninja,
   pkg-config,
   python3,
-  qtbase,
-  qtcharts,
+  qt5,
   tuxclocker-plugins,
   tuxclocker-without-unfree,
-  wrapQtAppsHook,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tuxclocker";
-  version = "1.5.1";
+  version = "1.5.1-unstable-2026-08-19";
 
   src = fetchFromGitHub {
     owner = "Lurkki14";
     repo = "tuxclocker";
     fetchSubmodules = true;
-    rev = finalAttrs.version;
-    hash = "sha256-QLKLqTCpVMWxlDINa8Bo1vgCDcjwovoaXUs/PdMnxv0=";
+    rev = "c7c9021e6c32f3df581f266ccab4275d29810be1";
+    hash = "sha256-FMLpzt/VFzzFdn2b8MUxjPowLJu+tHiJhCDum5I6kSU=";
   };
 
   nativeBuildInputs = [
@@ -34,13 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    wrapQtAppsHook
+    qt5.wrapQtAppsHook
   ];
 
   buildInputs = [
     boost
-    qtbase
-    qtcharts
+    qt5.qtbase
+    qt5.qtcharts
   ];
 
   postInstall = ''
@@ -54,8 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dplugins=false"
   ];
 
-  passthru.tests = {
-    inherit tuxclocker-without-unfree;
+  passthru = {
+    tests = {
+      inherit tuxclocker-without-unfree;
+    };
+    updateScript = unstableGitUpdater { };
   };
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45f38bedb95a..36fa8c6b3e44 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9285,11 +9285,11 @@ with pkgs;
     wlroots = wlroots_0_20;
   };
 
-  tuxclocker = libsForQt5.callPackage ../applications/misc/tuxclocker {
+  tuxclocker = callPackage ../applications/misc/tuxclocker {
     tuxclocker-plugins = tuxclocker-plugins-with-unfree;
   };
 
-  tuxclocker-without-unfree = libsForQt5.callPackage ../applications/misc/tuxclocker { };
+  tuxclocker-without-unfree = callPackage ../applications/misc/tuxclocker { };
 
   linphonePackages = recurseIntoAttrs (
     callPackage ../applications/networking/instant-messengers/linphone { }
