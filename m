From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/27] magnum: review fixes
Date: Wed, 04 Nov 2026 13:27:03 +0000
Message-ID: <583190.patch.0d931b31f77a@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/0d931b31f77a81cd68ee89ed1e5022ff24492256
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corrade/package.nix            |  8 ++++----
 pkgs/by-name/ma/magnum-examples/package.nix    |  2 +-
 pkgs/by-name/ma/magnum-extras/package.nix      |  8 ++++----
 pkgs/by-name/ma/magnum-integration/package.nix |  8 ++++----
 pkgs/by-name/ma/magnum-plugins/package.nix     | 10 +++++-----
 pkgs/by-name/ma/magnum/package.nix             | 10 +++++-----
 6 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/co/corrade/package.nix b/pkgs/by-name/co/corrade/package.nix
index f83a27612368..7936f5f0500c 100644
--- a/pkgs/by-name/co/corrade/package.nix
+++ b/pkgs/by-name/co/corrade/package.nix
@@ -57,11 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
   # export HOME=/root
   # '';
 
-  meta = with lib; {
+  meta = {
     description = "C++11 multiplatform utility library";
     homepage = "https://github.com/mosra/corrade";
-    license = licenses.mit;
-    maintainers = with maintainers; [ arntanguy ];
-    platforms = platforms.all;
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.arntanguy ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 })
diff --git a/pkgs/by-name/ma/magnum-examples/package.nix b/pkgs/by-name/ma/magnum-examples/package.nix
index 0c536e83ae5c..c46f00fba2a0 100644
--- a/pkgs/by-name/ma/magnum-examples/package.nix
+++ b/pkgs/by-name/ma/magnum-examples/package.nix
@@ -160,7 +160,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     description = "Examples for the Magnum C++11 graphics engine";
-    homepage = "https://github.com/msora/magnum-examples";
+    homepage = "https://github.com/mosra/magnum-examples";
     license = licenses.mit;
     platforms = platforms.all;
   };
diff --git a/pkgs/by-name/ma/magnum-extras/package.nix b/pkgs/by-name/ma/magnum-extras/package.nix
index 6c585e0cc6d5..2990549a9af2 100644
--- a/pkgs/by-name/ma/magnum-extras/package.nix
+++ b/pkgs/by-name/ma/magnum-extras/package.nix
@@ -56,10 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
     export ALSOFT_DRIVERS=null
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Extras for the Magnum C++11 graphics engine";
-    homepage = "https://github.com/msora/magnum-extras";
-    license = licenses.mit;
-    platforms = platforms.all;
+    homepage = "https://github.com/mosra/magnum-extras";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix ++ lib.plateforms.windows;
   };
 })
diff --git a/pkgs/by-name/ma/magnum-integration/package.nix b/pkgs/by-name/ma/magnum-integration/package.nix
index d0c158ecce35..db54c233f36f 100644
--- a/pkgs/by-name/ma/magnum-integration/package.nix
+++ b/pkgs/by-name/ma/magnum-integration/package.nix
@@ -77,11 +77,11 @@ stdenv.mkDerivation (_finalAttrs: {
 
   patches = lib.optional withImguiIntegration ./imgui_disable_tests.patch;
 
-  meta = with lib; {
+  meta = {
     description = "Integration libraries for the Magnum C++11 graphics engine";
     homepage = "https://github.com/mosra/magnum-integration";
-    license = licenses.mit;
-    maintainers = with maintainers; [ arntanguy ];
-    platforms = platforms.all;
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.arntanguy ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 })
diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
index 0217ffc83041..0d7d06dc36c2 100644
--- a/pkgs/by-name/ma/magnum-plugins/package.nix
+++ b/pkgs/by-name/ma/magnum-plugins/package.nix
@@ -177,11 +177,11 @@ stdenv.mkDerivation (_finalAttrs: {
     "Faad2AudioImporter"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Plugins for the Magnum C++11 graphics engine";
-    homepage = "https://github.com/msora/magnum-plugins";
-    license = licenses.mit;
-    maintainers = with maintainers; [ arntanguy ];
-    platforms = platforms.all;
+    homepage = "https://github.com/mosra/magnum-plugins";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.arntanguy ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 })
diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
index 4b8a0e2c2daa..6971ef044b85 100644
--- a/pkgs/by-name/ma/magnum/package.nix
+++ b/pkgs/by-name/ma/magnum/package.nix
@@ -169,11 +169,11 @@ stdenv.mkDerivation (finalAttrs: {
       };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Lightweight and modular C++11 graphics middleware for games and data visualization ";
-    homepage = "https://github.com/msora/magnum";
-    license = licenses.mit;
-    maintainers = with maintainers; [ arntanguy ];
-    platforms = platforms.all;
+    homepage = "https://github.com/mosra/magnum";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.arntanguy ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 })
