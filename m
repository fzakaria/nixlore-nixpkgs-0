From: "b521f771d8991e6f1d8e65ae05a8d783" <kiwi-uncurled-salt@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/41] formatting
Date: Thu, 21 Aug 2025 11:31:49 +0000
Message-ID: <435551.patch.eb5f5e37b732@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/eb5f5e37b732d736709d383004f3280badd05223
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-back-gcc/package.nix | 15 ++++++++++++--
 pkgs/by-name/gn/gnustep-base-gcc/package.nix | 18 ++++++++++++++---
 pkgs/by-name/gn/gnustep-gui-gcc/package.nix  | 17 +++++++++++++---
 pkgs/by-name/gn/gnustep-make-gcc/package.nix | 21 +++++++++++++++++---
 pkgs/by-name/go/gobjc/package.nix            |  2 +-
 5 files changed, 61 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-back-gcc/package.nix b/pkgs/by-name/gn/gnustep-back-gcc/package.nix
index aa4376fbe752..581ec10f4941 100644
--- a/pkgs/by-name/gn/gnustep-back-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-back-gcc/package.nix
@@ -6,13 +6,24 @@
 }:
 
 gobjcStdenv.mkDerivation (finalAttrs: {
-  inherit (gnustep-back) version src nativeBuildInputs buildInputs;
+  inherit (gnustep-back)
+    version
+    src
+    nativeBuildInputs
+    buildInputs
+    ;
   pname = "gnustep-back-gcc";
 
   propagatedBuildInputs = [ gnustep-gui-gcc ];
 
   meta = {
     description = "Generic backend for GNUstep (GCC environment)";
-    inherit (gnustep-back.meta) mainProgram homepage license platforms maintainers;
+    inherit (gnustep-back.meta)
+      mainProgram
+      homepage
+      license
+      platforms
+      maintainers
+      ;
   };
 })
diff --git a/pkgs/by-name/gn/gnustep-base-gcc/package.nix b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
index 6c0a807c9a69..084a226f5c7f 100644
--- a/pkgs/by-name/gn/gnustep-base-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
@@ -20,12 +20,18 @@
   libxml2,
   libxslt,
   portaudio,
-  gnustep-base
+  gnustep-base,
 }:
 
 gobjcStdenv.mkDerivation (finalAttrs: {
   pname = "gnustep-base-gcc";
-  inherit (gnustep-base) version src outputs patches nativeBuildInputs;
+  inherit (gnustep-base)
+    version
+    src
+    outputs
+    patches
+    nativeBuildInputs
+    ;
 
   propagatedNativeBuildInputs = [
     gnustep-make-gcc
@@ -53,7 +59,13 @@ gobjcStdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    inherit (gnustep-base.meta) changelog homepage license platforms maintainers;
+    inherit (gnustep-base.meta)
+      changelog
+      homepage
+      license
+      platforms
+      maintainers
+      ;
     description = "Implementation of AppKit and Foundation libraries of OPENSTEP and Cocoa (GCC Environment)";
   };
 })
diff --git a/pkgs/by-name/gn/gnustep-gui-gcc/package.nix b/pkgs/by-name/gn/gnustep-gui-gcc/package.nix
index 54c61f17de0a..100d131e3ebc 100644
--- a/pkgs/by-name/gn/gnustep-gui-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-gui-gcc/package.nix
@@ -4,17 +4,28 @@
   fetchzip,
   gnustep-base-gcc,
   wrapGNUstepAppsHook,
-  gnustep-gui
+  gnustep-gui,
 }:
 
 gobjcStdenv.mkDerivation (finalAttrs: {
-  inherit (gnustep-gui) version src nativeBuildInputs patches;
+  inherit (gnustep-gui)
+    version
+    src
+    nativeBuildInputs
+    patches
+    ;
   pname = "gnustep-gui-gcc";
 
   propagatedBuildInputs = [ gnustep-base-gcc ];
 
   meta = {
-    inherit (gnustep-gui.meta) changelog homepage license platforms maintainers;
+    inherit (gnustep-gui.meta)
+      changelog
+      homepage
+      license
+      platforms
+      maintainers
+      ;
     description = "GUI class library of GNUstep (GCC Environment)";
   };
 })
diff --git a/pkgs/by-name/gn/gnustep-make-gcc/package.nix b/pkgs/by-name/gn/gnustep-make-gcc/package.nix
index a0d43c0c0850..73da8beea919 100644
--- a/pkgs/by-name/gn/gnustep-make-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-make-gcc/package.nix
@@ -4,15 +4,30 @@
   fetchurl,
   gnustep-libobjc,
   which,
-  gnustep-make
+  gnustep-make,
 }:
 
 gobjcStdenv.mkDerivation (finalAttrs: {
-  inherit (gnustep-make) version src configureFlags preConfigure makeFlags propagatedBuildInputs patches setupHook;
+  inherit (gnustep-make)
+    version
+    src
+    configureFlags
+    preConfigure
+    makeFlags
+    propagatedBuildInputs
+    patches
+    setupHook
+    ;
   pname = "gnustep-make-gcc";
 
   meta = {
-    inherit (gnustep-make.meta) changelog homepage license platforms maintainers;
+    inherit (gnustep-make.meta)
+      changelog
+      homepage
+      license
+      platforms
+      maintainers
+      ;
     description = "Build manager for GNUstep (GCC environment)";
   };
 })
diff --git a/pkgs/by-name/go/gobjc/package.nix b/pkgs/by-name/go/gobjc/package.nix
index f5ff985d04a3..7b71559f7274 100644
--- a/pkgs/by-name/go/gobjc/package.nix
+++ b/pkgs/by-name/go/gobjc/package.nix
@@ -8,4 +8,4 @@ wrapCC (
     langObjCpp = true;
     langObjC = true;
   }
-)
\ No newline at end of file
+)
