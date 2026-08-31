From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ripcord: use top-level callPackage
Date: Mon, 31 Aug 2026 15:50:31 +0000
Message-ID: <558454.patch.378be798044d@nixpkgs.nixlore.dev>
In-Reply-To: <558454@nixpkgs.nixlore.dev>
References: <558454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558454/commits/378be798044d6ba7178fe4f45b7a592f5fc1f301
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/ripcord/default.nix    | 19 +++++++------------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
index b58956f38159..b8a61c93aee0 100644
--- a/pkgs/applications/networking/instant-messengers/ripcord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
@@ -4,12 +4,7 @@
   fetchurl,
   makeFontsConf,
   appimageTools,
-  qtbase,
-  qtsvg,
-  qtmultimedia,
-  qtwebsockets,
-  qtimageformats,
-  wrapQtAppsHook,
+  qt5,
   autoPatchelfHook,
   desktop-file-utils,
   imagemagick,
@@ -45,18 +40,18 @@ stdenv.mkDerivation rec {
     autoPatchelfHook
     desktop-file-utils
     imagemagick
-    wrapQtAppsHook
+    qt5.wrapQtAppsHook
   ];
   buildInputs = [
     libsodium
     libopus
     libGL
     alsa-lib
-    qtbase
-    qtsvg
-    qtmultimedia
-    qtwebsockets
-    qtimageformats
+    qt5.qtbase
+    qt5.qtsvg
+    qt5.qtmultimedia
+    qt5.qtwebsockets
+    qt5.qtimageformats
     libx11
     libxscrnsaver
     libxcursor
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8511450f7d1d..44bcc594d450 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9108,7 +9108,7 @@ with pkgs;
 
   ringboard-wayland = callPackage ../by-name/ri/ringboard/package.nix { displayServer = "wayland"; };
 
-  ripcord = qt5.callPackage ../applications/networking/instant-messengers/ripcord { };
+  ripcord = callPackage ../applications/networking/instant-messengers/ripcord { };
 
   inherit (callPackage ../applications/networking/cluster/rke2 { })
     rke2_1_33
