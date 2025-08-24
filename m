From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.sierra-breeze-enhanced: add finalAttrs and unstable git updater
Date: Sun, 24 Aug 2025 15:10:03 +0000
Message-ID: <436501.patch.0281bff5cfb7@nixpkgs.nixlore.dev>
In-Reply-To: <436501@nixpkgs.nixlore.dev>
References: <436501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436501/commits/0281bff5cfb7323a7a6bf2633d63c7a2773ccf8b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../si/sierra-breeze-enhanced/package.nix     | 23 +++++++++++--------
 pkgs/top-level/aliases.nix                    |  2 --
 2 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/si/sierra-breeze-enhanced/package.nix b/pkgs/by-name/si/sierra-breeze-enhanced/package.nix
index 0014f68370cb..58a3cfe7c354 100644
--- a/pkgs/by-name/si/sierra-breeze-enhanced/package.nix
+++ b/pkgs/by-name/si/sierra-breeze-enhanced/package.nix
@@ -2,12 +2,11 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  extra-cmake-modules,
-  wrapQtAppsHook,
-  kwin,
+  kdePackages,
   lib,
+  unstableGitUpdater,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sierra-breeze-enhanced";
   version = "2.1.1-unstable-2025-10-14";
 
@@ -20,10 +19,12 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
-    wrapQtAppsHook
+    kdePackages.extra-cmake-modules
+    kdePackages.wrapQtAppsHook
+  ];
+  buildInputs = [
+    kdePackages.kwin
   ];
-  buildInputs = [ kwin ];
 
   cmakeFlags = [
     "-DCMAKE_INSTALL_PREFIX=$out"
@@ -31,11 +32,15 @@ stdenv.mkDerivation rec {
     "-DKDE_INSTALL_USE_QT_SYS_PATHS=ON"
   ];
 
+  passthru.updateScript = unstableGitUpdater {
+    branch = "master";
+  };
+
   meta = {
     description = "OSX-like window decoration for KDE Plasma written in C++";
     homepage = "https://github.com/kupiqu/SierraBreezeEnhanced";
-    changelog = "https://github.com/kupiqu/SierraBreezeEnhanced/releases/tag/V${version}";
+    changelog = "https://github.com/kupiqu/SierraBreezeEnhanced/compare/V.2.1.1...${finalAttrs.src.rev}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ A1ca7raz ];
   };
-}
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 626bcab2aec7..6d5080a4f723 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -181,7 +181,6 @@ let
       qmlkonsole
       rocs
       shelf
-      sierra-breeze-enhanced
       soundkonverter
       station
       telly-skout
@@ -1714,7 +1713,6 @@ mapAliases {
   shared_desktop_ontologies = throw "'shared_desktop_ontologies' has been removed as it had been abandoned upstream"; # Added 2025-11-09
   shipyard = throw "'shipyard' has been renamed to/replaced by 'jumppad'"; # Converted to throw 2025-10-27
   siduck76-st = throw "'siduck76-st' has been renamed to/replaced by 'st-snazzy'"; # Converted to throw 2025-10-27
-  sierra-breeze-enhanced = throw "'sierra-breeze-enhanced' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   signal-desktop-source = throw "'signal-desktop-source' has been renamed to/replaced by 'signal-desktop'"; # Converted to throw 2025-10-27
   simplesamlphp = throw "'simplesamlphp' was removed because it was unmaintained in nixpkgs"; # Added 2025-10-17
   sioclient = throw "'sioclient' has been removed as it is no longer used by freedv, and doesn't build with newer asio"; # Added 2025-12-03
