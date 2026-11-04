From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_{26,27}: add function to check if internally-linked PIE is supported for platform
Date: Wed, 04 Nov 2026 23:29:17 +0000
Message-ID: <583379.patch.149ca83fe739@nixpkgs.nixlore.dev>
In-Reply-To: <583379@nixpkgs.nixlore.dev>
References: <583379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583379/commits/149ca83fe7396940207f42eca766419cbc4f7e9e
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.26.nix    | 18 ++++++++++++++++++
 pkgs/development/compilers/go/1.27.nix    | 20 ++++++++++++++++++++
 pkgs/development/compilers/go/generic.nix | 11 +++++++++++
 3 files changed, 49 insertions(+)

diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index 3d1fc53257ec..ac65f1af9d1f 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -19,4 +19,22 @@ mkGoDerivation (finalAttrs: {
     ./go_no_vendor_checks-1.26.patch
   ];
   buildGoModule = buildGo126Module;
+  internalPIESupport = {
+    android = [ "arm64" ];
+    darwin = [
+      "amd64"
+      "arm64"
+    ];
+    linux = [
+      "amd64"
+      "arm64"
+      "loong64"
+      "ppc64le"
+    ];
+    windows = [
+      "386"
+      "amd64"
+      "arm64"
+    ];
+  };
 })
diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index ab26613c868e..971788107ae4 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -19,4 +19,24 @@ mkGoDerivation (finalAttrs: {
     ./go_no_vendor_checks-1.27.patch
   ];
   buildGoModule = buildGo127Module;
+  internalPIESupport = {
+    android = [ "arm64" ];
+    darwin = [
+      "amd64"
+      "arm64"
+    ];
+    linux = [
+      "amd64"
+      "arm64"
+      "loong64"
+      "ppc64"
+      "ppc64le"
+      "s390x"
+    ];
+    windows = [
+      "386"
+      "amd64"
+      "arm64"
+    ];
+  };
 })
diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
index e50fae2fa9f9..f9b6aec36897 100644
--- a/pkgs/development/compilers/go/generic.nix
+++ b/pkgs/development/compilers/go/generic.nix
@@ -15,12 +15,18 @@ lib.extendMkDerivation {
   constructDrv = stdenv.mkDerivation;
   excludeDrvArgNames = [
     "buildGoModule"
+    "internalPIESupport"
   ];
   extendDrvArgs =
     finalAttrs:
     {
       patches ? [ ],
       buildGoModule,
+      # An attrset representing the platforms the toolchain supports
+      # PIE with internal linking for. The key is the GOOS; the value
+      # is a list of GOARCHes.
+      # Sourced from src/internal/platform/supported.go:InternalLinkPIESupported()
+      internalPIESupport ? { },
       ...
     }:
     let
@@ -178,6 +184,11 @@ lib.extendMkDerivation {
           go = finalAttrs.finalPackage;
           inherit buildGoModule;
         };
+
+        # Tests whether this version of Go supports PIE when internally linking.
+        # Internally linking is required when CGo is disabled, so this can be used to
+        # determine if you should pass the flag enabling PIE.
+        internalPIESupported = goAttrs: lib.elem goAttrs.GOARCH (internalPIESupport.${goAttrs.GOOS} or [ ]);
       };
 
       __structuredAttrs = true;
