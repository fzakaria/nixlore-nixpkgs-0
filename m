From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vapoursynth-editor: R19-mod-4 -> R19-mod-6.8
Date: Sat, 30 May 2026 15:11:29 +0000
Message-ID: <525992.patch.7f09b1c6cd2f@nixpkgs.nixlore.dev>
In-Reply-To: <525992@nixpkgs.nixlore.dev>
References: <525992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525992/commits/7f09b1c6cd2f24fdb967cc20fb6285a546e807f2
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/va/vapoursynth-editor/package.nix | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/va/vapoursynth-editor/package.nix b/pkgs/by-name/va/vapoursynth-editor/package.nix
index 6447ca94970b..91e130373c43 100644
--- a/pkgs/by-name/va/vapoursynth-editor/package.nix
+++ b/pkgs/by-name/va/vapoursynth-editor/package.nix
@@ -6,19 +6,19 @@
   runCommand,
   python3,
   vapoursynth,
-  qt5,
+  qt6,
 }:
 
 let
   unwrapped = stdenv.mkDerivation rec {
     pname = "vapoursynth-editor";
-    version = "R19-mod-4";
+    version = "R19-mod-6.8";
 
     src = fetchFromGitHub {
       owner = "YomikoR";
       repo = "vapoursynth-editor";
-      rev = lib.toLower version;
-      hash = "sha256-+/9j9DJDGXbuTvE8ZXIu6wjcof39SyatS36Q6y9hLPg=";
+      tag = version;
+      hash = "sha256-eSdyhKRNsZeSRqkn5SzbB5YRuKehgCJD03PYiD5zQ/Y=";
     };
 
     postPatch = ''
@@ -27,16 +27,20 @@ let
     '';
 
     nativeBuildInputs = [
-      qt5.qmake
-      qt5.wrapQtAppsHook
+      qt6.qmake
+      qt6.wrapQtAppsHook
     ];
 
     buildInputs = [
-      qt5.qtbase
+      qt6.qtbase
       vapoursynth
-      qt5.qtwebsockets
+      qt6.qtwebsockets
+      qt6.qt5compat
     ];
 
+    # ../../common-src/helpers.h:4:10: fatal error: VapourSynth4.h: No such file or directory
+    env.NIX_CFLAGS_COMPILE = "-I${lib.getInclude vapoursynth}/include/vapoursynth";
+
     dontWrapQtApps = true;
 
     preConfigure = "cd pro";
