From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] systemdgenie: 0.99.0 -> 0.99.0-unstable-2025-10-11
Date: Sat, 11 Oct 2025 18:49:57 +0000
Message-ID: <451085.patch.4c63d537b59e@nixpkgs.nixlore.dev>
In-Reply-To: <451085@nixpkgs.nixlore.dev>
References: <451085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451085/commits/4c63d537b59edf59479ac8153d81ebdf27cd5ef2
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/systemdgenie/default.nix           | 26 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/system/systemdgenie/default.nix b/pkgs/applications/system/systemdgenie/default.nix
index 0131be7ebc71..ed1a07f1d0a0 100644
--- a/pkgs/applications/system/systemdgenie/default.nix
+++ b/pkgs/applications/system/systemdgenie/default.nix
@@ -2,32 +2,34 @@
   stdenv,
   lib,
   cmake,
-  extra-cmake-modules,
-  kxmlgui,
   fetchFromGitLab,
-  kdelibs4support,
-  wrapQtAppsHook,
+  kdePackages,
+  pkg-config,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "systemdgenie";
-  version = "0.99.0";
+  version = "0.99.0-unstable-2025-10-11";
+
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     repo = "SystemdGenie";
     owner = "system";
-    rev = "v${version}";
-    hash = "sha256-y+A2OuK1ZooPY5W0SsXEb1aaOAJ2b7QSwiumolmAaR4=";
+    rev = "dcfd937a711fb124da6c717c51334dbbb430e48e";
+    hash = "sha256-X/qUWStT3vRvJNQMdzUV818bsZkbxaaAd7RHJcK+WEE=";
   };
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
-    wrapQtAppsHook
+    pkg-config
+    kdePackages.extra-cmake-modules
+    kdePackages.wrapQtAppsHook
   ];
 
   buildInputs = [
-    kxmlgui
-    kdelibs4support
+    kdePackages.kirigami-addons
+    kdePackages.kio
+    kdePackages.ktexteditor
+    kdePackages.kxmlgui
   ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c3c0bff12c8..c79729bb9f3a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4096,7 +4096,7 @@ with pkgs;
     w3m = w3m-batch;
   };
 
-  systemdgenie = libsForQt5.callPackage ../applications/system/systemdgenie { };
+  systemdgenie = callPackage ../applications/system/systemdgenie { };
 
   tartube = callPackage ../applications/video/tartube { };
 
