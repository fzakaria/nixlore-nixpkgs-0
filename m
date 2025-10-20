From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stacer: modernize
Date: Mon, 20 Oct 2025 21:57:31 +0000
Message-ID: <454007.patch.5f9c596812f7@nixpkgs.nixlore.dev>
In-Reply-To: <454007@nixpkgs.nixlore.dev>
References: <454007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454007/commits/5f9c596812f7f097a53b7537c2bf15733233a456
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/tools/system/stacer/default.nix | 32 +++++++++++++++-------------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/system/stacer/default.nix b/pkgs/tools/system/stacer/default.nix
index fd7dc9b4e337..39261ec34a87 100644
--- a/pkgs/tools/system/stacer/default.nix
+++ b/pkgs/tools/system/stacer/default.nix
@@ -3,20 +3,20 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  qtcharts,
   qttools,
   wrapQtAppsHook,
+  qtcharts,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "stacer";
   version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "oguzhaninan";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0qndzzkbq6abapvwq202kva8j619jdn9977sbqmmfs9zkjz4mbsd";
+    repo = "stacer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ta9Kvpw/aVcrXvqclGyTKRiJ1J4CCMz3VUsZvOb/zWI=";
   };
 
   cmakeFlags = [
@@ -25,20 +25,22 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace stacer/Managers/app_manager.cpp \
-      --replace 'qApp->applicationDirPath() + "/translations"' \
+      --replace-fail 'qApp->applicationDirPath() + "/translations"' \
                 'QStandardPaths::locate(QStandardPaths::AppDataLocation, "translations", QStandardPaths::LocateDirectory)'
   '';
 
-  buildInputs = [
-    qtcharts
-    qttools
-  ];
+  strictDeps = true;
 
   nativeBuildInputs = [
     cmake
+    qttools
     wrapQtAppsHook
   ];
 
+  buildInputs = [
+    qtcharts
+  ];
+
   preConfigure = ''
     lrelease stacer/stacer.pro
   '';
@@ -47,12 +49,12 @@ stdenv.mkDerivation rec {
     install -Dm644 ../translations/*.qm -t $out/share/stacer/translations
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Linux System Optimizer and Monitoring";
     homepage = "https://github.com/oguzhaninan/stacer";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ dit7ya ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dit7ya ];
+    platforms = lib.platforms.linux;
     mainProgram = "stacer";
   };
-}
+})
