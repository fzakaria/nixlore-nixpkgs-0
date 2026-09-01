From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uefitoolPackages: use top-level callPackage
Date: Tue, 01 Sep 2026 23:40:49 +0000
Message-ID: <558943.patch.ddf4b6e470c4@nixpkgs.nixlore.dev>
In-Reply-To: <558943@nixpkgs.nixlore.dev>
References: <558943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558943/commits/ddf4b6e470c40292817c7336288826fd517c389b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/uefitool/old-engine.nix | 12 ++++++------
 pkgs/tools/system/uefitool/variants.nix   |  6 +++---
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/system/uefitool/old-engine.nix b/pkgs/tools/system/uefitool/old-engine.nix
index ba22a2348cc1..351f2d295d48 100644
--- a/pkgs/tools/system/uefitool/old-engine.nix
+++ b/pkgs/tools/system/uefitool/old-engine.nix
@@ -1,14 +1,13 @@
 {
   lib,
-  mkDerivation,
+  stdenv,
   fetchFromGitHub,
-  qtbase,
-  qmake,
+  qt5,
   cmake,
   zip,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "uefitool";
   version = "0.28.0";
 
@@ -19,11 +18,12 @@ mkDerivation rec {
     tag = version;
   };
 
-  buildInputs = [ qtbase ];
+  buildInputs = [ qt5.qtbase ];
   nativeBuildInputs = [
-    qmake
+    qt5.qmake
     cmake
     zip
+    qt5.wrapQtAppsHook
   ];
 
   dontConfigure = true;
diff --git a/pkgs/tools/system/uefitool/variants.nix b/pkgs/tools/system/uefitool/variants.nix
index 173113e1ca66..9ee6607b7841 100644
--- a/pkgs/tools/system/uefitool/variants.nix
+++ b/pkgs/tools/system/uefitool/variants.nix
@@ -1,5 +1,5 @@
-{ libsForQt5, qt6Packages }:
+{ callPackage }:
 {
-  new-engine = qt6Packages.callPackage ./new-engine.nix { };
-  old-engine = libsForQt5.callPackage ./old-engine.nix { };
+  new-engine = callPackage ./new-engine.nix { };
+  old-engine = callPackage ./old-engine.nix { };
 }
