From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boost191: strictDeps
Date: Tue, 05 May 2026 20:02:05 +0000
Message-ID: <517008.patch.424025f2dba9@nixpkgs.nixlore.dev>
In-Reply-To: <517008@nixpkgs.nixlore.dev>
References: <517008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517008/commits/424025f2dba96ee498471fa9a3771b70b4f07b3e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/boost/1.91.nix    | 31 ++++++++++++--------
 pkgs/development/libraries/boost/generic.nix |  3 +-
 2 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/boost/1.91.nix b/pkgs/development/libraries/boost/1.91.nix
index e168957577fa..86eaf336d552 100644
--- a/pkgs/development/libraries/boost/1.91.nix
+++ b/pkgs/development/libraries/boost/1.91.nix
@@ -1,21 +1,26 @@
-{ callPackage, fetchurl, ... }@args:
+{
+  lib,
+  callPackage,
+  fetchurl,
+  ...
+}@args:
 
 callPackage ./generic.nix (
   args
   // rec {
     version = "1.91.0";
 
-    src =
-      let
-        underVersion = builtins.replaceStrings [ "." ] [ "_" ] version;
-      in
-      fetchurl {
-        urls = [
-          "https://archives.boost.io/release/${version}/source/boost_${underVersion}.tar.bz2"
-          # "mirror://sourceforge/boost/boost_${underVersion}.tar.bz2" 1.91.0.beta1 is available, but not 1.91.0
-        ];
-        # SHA256 from https://www.boost.org/releases/1.91.0/
-        sha256 = "de5e6b0e4913395c6bdfa90537febd9028ea4c0735d2cdb0cd9b45d5f51264f5";
-      };
+    src = fetchurl {
+      urls = [
+        "https://archives.boost.io/release/${version}/source/boost_${
+          lib.replaceString "." "_" version
+        }.tar.bz2"
+        # "mirror://sourceforge/boost/boost_${underVersion}.tar.bz2" 1.91.0.beta1 is available, but not 1.91.0
+      ];
+      # SHA256 from https://www.boost.org/releases/1.91.0/
+      sha256 = "de5e6b0e4913395c6bdfa90537febd9028ea4c0735d2cdb0cd9b45d5f51264f5";
+    };
+
+    strictDeps = true;
   }
 )
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 09e6aa28c567..b8fc23f66927 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -45,6 +45,7 @@
   # Attributes inherit from specific versions
   version,
   src,
+  strictDeps ? false,
   ...
 }:
 
@@ -161,7 +162,7 @@ in
 stdenv.mkDerivation {
   pname = "boost";
 
-  inherit src version;
+  inherit src version strictDeps;
 
   patchFlags = [ ];
 
