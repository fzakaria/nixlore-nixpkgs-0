From: "JumpIn-Git" <yaasirali0@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: fix linux runtime crash by adding zlib
Date: Mon, 09 Nov 2026 13:33:35 +0000
Message-ID: <585461.patch.fb62e8f565d0@nixpkgs.nixlore.dev>
In-Reply-To: <585461@nixpkgs.nixlore.dev>
References: <585461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585461/commits/fb62e8f565d06edac5429828eb24f1962b0b0825
X-GitHub-Login: JumpIn-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes this error: `/run/current-system/sw/bin/localsend_app: error while
loading shared libraries: libz.so.1: cannot open shared object file: No
such file or directory`
ive tested it on my laptop, works perfectly. not sure if this is needed
on macos though. formatted with nixmft-rs.
nixpkgs newb, lmk if i did anything wrong.
---
 pkgs/by-name/lo/localsend/linux.nix   | 14 ++++++++++++--
 pkgs/by-name/lo/localsend/package.nix |  6 ++++++
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/localsend/linux.nix b/pkgs/by-name/lo/localsend/linux.nix
index be060d40ddee..5c1874a9bbc4 100644
--- a/pkgs/by-name/lo/localsend/linux.nix
+++ b/pkgs/by-name/lo/localsend/linux.nix
@@ -13,9 +13,12 @@
   # nativeBuildInputs
   copyDesktopItems,
   makeDesktopItem,
+  pkg-config,
+  autoPatchelfHook,
 
   # buildInputs
   libayatana-appindicator,
+  zlib,
 
   # passthru
   nixosTests,
@@ -47,9 +50,16 @@ flutter341.buildFlutterApplication (finalAttrs: {
       --replace-fail 'Exec=''${Platform.resolvedExecutable}' "Exec=localsend_app"
   '';
 
-  nativeBuildInputs = [ copyDesktopItems ];
+  nativeBuildInputs = [
+    copyDesktopItems
+    pkg-config
+    autoPatchelfHook
+  ];
 
-  buildInputs = [ libayatana-appindicator ];
+  buildInputs = [
+    libayatana-appindicator
+    zlib
+  ];
 
   customSourceBuilders.rust_lib_localsend_app =
     { version, src, ... }:
diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index 2808254b3308..6b10bd97f87b 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -12,9 +12,12 @@
   makeBinaryWrapper,
   makeDesktopItem,
   undmg,
+  pkg-config,
+  autoPatchelfHook,
 
   # buildInputs
   libayatana-appindicator,
+  zlib,
 
   # passthru
   nixosTests,
@@ -69,8 +72,11 @@ else
 
       copyDesktopItems
       makeDesktopItem
+      pkg-config
+      autoPatchelfHook
 
       libayatana-appindicator
+      zlib
 
       nixosTests
       ;
