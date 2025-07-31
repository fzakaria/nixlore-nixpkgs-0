From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sbcl: set lisp attrs from passthru
Date: Thu, 31 Jul 2025 16:56:14 +0000
Message-ID: <429897.patch.69745c379a16@nixpkgs.nixlore.dev>
In-Reply-To: <429897@nixpkgs.nixlore.dev>
References: <429897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429897/commits/69745c379a16cbdd63a41e704014fb6b626431bb
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/default.nix | 21 ++++++++++++
 pkgs/top-level/all-packages.nix             | 36 +++------------------
 2 files changed, 25 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 1991e52f63cf..ea780295db60 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -19,6 +19,9 @@
   # of course we can’t do that because SBCL hasn’t been built yet, so we use
   # ECL but that’s much slower.
   bootstrapLisp ? null,
+  # lisp-modules related args
+  wrapLisp,
+  packageOverrides ? (self: super: { }),
 }:
 
 let
@@ -280,6 +283,24 @@ stdenv.mkDerivation (self: {
     ''
   );
 
+  passthru = {
+    inherit
+      (wrapLisp {
+        inherit packageOverrides;
+        pkg = self.finalPackage;
+        faslExt = "fasl";
+        flags = [
+          "--dynamic-space-size"
+          "3000"
+        ];
+      })
+      pkgs
+      withPackages
+      buildASDFSystem
+      withOverrides
+      ;
+  };
+
   meta = with lib; {
     description = "Common Lisp compiler";
     homepage = "https://sbcl.org";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index adb68b7c79a7..1b30f903475f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9892,38 +9892,10 @@ with pkgs;
   };
 
   # Steel Bank Common Lisp
-  sbcl_2_4_6 = wrapLisp {
-    pkg = callPackage ../development/compilers/sbcl { version = "2.4.6"; };
-    faslExt = "fasl";
-    flags = [
-      "--dynamic-space-size"
-      "3000"
-    ];
-  };
-  sbcl_2_4_10 = wrapLisp {
-    pkg = callPackage ../development/compilers/sbcl { version = "2.4.10"; };
-    faslExt = "fasl";
-    flags = [
-      "--dynamic-space-size"
-      "3000"
-    ];
-  };
-  sbcl_2_5_4 = wrapLisp {
-    pkg = callPackage ../development/compilers/sbcl { version = "2.5.4"; };
-    faslExt = "fasl";
-    flags = [
-      "--dynamic-space-size"
-      "3000"
-    ];
-  };
-  sbcl_2_5_5 = wrapLisp {
-    pkg = callPackage ../development/compilers/sbcl { version = "2.5.5"; };
-    faslExt = "fasl";
-    flags = [
-      "--dynamic-space-size"
-      "3000"
-    ];
-  };
+  sbcl_2_4_6 = callPackage ../development/compilers/sbcl { version = "2.4.6"; };
+  sbcl_2_4_10 = callPackage ../development/compilers/sbcl { version = "2.4.10"; };
+  sbcl_2_5_4 = callPackage ../development/compilers/sbcl { version = "2.5.4"; };
+  sbcl_2_5_5 = callPackage ../development/compilers/sbcl { version = "2.5.5"; };
   sbcl = sbcl_2_5_5;
 
   sbclPackages = recurseIntoAttrs sbcl.pkgs;
