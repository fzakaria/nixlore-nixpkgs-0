From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultrastar-manager: use top-level callPackage
Date: Fri, 28 Aug 2026 23:32:37 +0000
Message-ID: <557551.patch.0359829b9c0d@nixpkgs.nixlore.dev>
In-Reply-To: <557551@nixpkgs.nixlore.dev>
References: <557551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557551/commits/0359829b9c0d9b245b961f003a2093f50151d2cd
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ultrastar-manager/default.nix | 17 +++++++----------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/misc/ultrastar-manager/default.nix b/pkgs/tools/misc/ultrastar-manager/default.nix
index a7c2f7d0ad95..43406536ec63 100644
--- a/pkgs/tools/misc/ultrastar-manager/default.nix
+++ b/pkgs/tools/misc/ultrastar-manager/default.nix
@@ -3,12 +3,9 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
-  wrapQtAppsHook,
+  qt5,
   symlinkJoin,
-  qmake,
   diffPlugins,
-  qtbase,
-  qtmultimedia,
   taglib,
   libmediainfo,
   libzen,
@@ -20,8 +17,8 @@ let
   rev = "ef4524e2239ddbb60f26e05bfba1f4f28cb7b54f";
   sha256 = "0dl2qp686vbs160b3i9qypb7sv37phy2wn21kgzljbk3wnci3yv4";
   buildInputs = [
-    qtbase
-    qtmultimedia
+    qt5.qtbase
+    qt5.qtmultimedia
     taglib
     libmediainfo
     libzen
@@ -51,7 +48,7 @@ let
       name = "${src.name}-patched";
       inherit src;
 
-      nativeBuildInputs = [ wrapQtAppsHook ];
+      nativeBuildInputs = [ qt5.wrapQtAppsHook ];
 
       dontInstall = true;
 
@@ -87,9 +84,9 @@ let
       name = "ultrastar-manager-${name}-plugin-${version}";
       src = patchedSrc;
 
-      nativeBuildInputs = [ wrapQtAppsHook ];
+      nativeBuildInputs = [ qt5.wrapQtAppsHook ];
 
-      buildInputs = [ qmake ] ++ buildInputs;
+      buildInputs = [ qt5.qmake ] ++ buildInputs;
 
       postPatch = ''
         sed -e "s|DESTDIR = .*$|DESTDIR = $out|" \
@@ -141,7 +138,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     pkg-config
-    wrapQtAppsHook
+    qt5.wrapQtAppsHook
   ];
 
   inherit buildInputs;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8511450f7d1d..e8955c367373 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9895,7 +9895,7 @@ with pkgs;
 
   ultrastar-creator = callPackage ../tools/misc/ultrastar-creator { };
 
-  ultrastar-manager = libsForQt5.callPackage ../tools/misc/ultrastar-manager { };
+  ultrastar-manager = callPackage ../tools/misc/ultrastar-manager { };
 
   # To ensure vdrift's code is built on hydra
   vdrift-bin = vdrift.bin;
