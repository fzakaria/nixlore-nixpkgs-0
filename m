From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] immersed: use passthru
Date: Mon, 09 Mar 2026 20:38:08 +0000
Message-ID: <498346.patch.2ce637dbe752@nixpkgs.nixlore.dev>
In-Reply-To: <498346@nixpkgs.nixlore.dev>
References: <498346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498346/commits/2ce637dbe7524a54bcb0e163a3c9c40bbfb96f50
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immersed/darwin.nix  |  2 ++
 pkgs/by-name/im/immersed/linux.nix   |  8 ++++++-
 pkgs/by-name/im/immersed/package.nix | 32 ++++++++--------------------
 3 files changed, 18 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/im/immersed/darwin.nix b/pkgs/by-name/im/immersed/darwin.nix
index e156cc493c8e..d79544690fb8 100644
--- a/pkgs/by-name/im/immersed/darwin.nix
+++ b/pkgs/by-name/im/immersed/darwin.nix
@@ -4,6 +4,7 @@
   version,
   src,
   meta,
+  passthru,
   undmg,
 }:
 
@@ -13,6 +14,7 @@ stdenv.mkDerivation {
     version
     src
     meta
+    passthru
     ;
 
   nativeBuildInputs = [ undmg ];
diff --git a/pkgs/by-name/im/immersed/linux.nix b/pkgs/by-name/im/immersed/linux.nix
index 36b46c4c8916..0ce1817838fa 100644
--- a/pkgs/by-name/im/immersed/linux.nix
+++ b/pkgs/by-name/im/immersed/linux.nix
@@ -3,6 +3,7 @@
   version,
   src,
   meta,
+  passthru,
   appimageTools,
   libgpg-error,
 }:
@@ -20,7 +21,12 @@ let
 in
 
 appimageTools.wrapAppImage {
-  inherit pname version meta;
+  inherit
+    pname
+    version
+    meta
+    passthru
+    ;
   src = src';
 
   extraPkgs =
diff --git a/pkgs/by-name/im/immersed/package.nix b/pkgs/by-name/im/immersed/package.nix
index 37d568193633..3880a64a8e40 100644
--- a/pkgs/by-name/im/immersed/package.nix
+++ b/pkgs/by-name/im/immersed/package.nix
@@ -36,30 +36,16 @@ let
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 
-in
-
-(
-  if stdenv.hostPlatform.isDarwin then
-    callPackage ./darwin.nix {
-      inherit
-        pname
-        version
-        src
-        meta
-        ;
-    }
-  else
-    callPackage ./linux.nix {
-      inherit
-        pname
-        version
-        src
-        meta
-        ;
-    }
-)
-// {
   passthru = {
     inherit sources;
   };
+in
+callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
+  inherit
+    pname
+    version
+    src
+    meta
+    passthru
+    ;
 }
