From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boost189: move cygwin patch to generic.nix
Date: Sun, 08 Mar 2026 12:30:41 +0000
Message-ID: <497889.patch.7161a38c256a@nixpkgs.nixlore.dev>
In-Reply-To: <497889@nixpkgs.nixlore.dev>
References: <497889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497889/commits/7161a38c256aede0e3438a39014b539ef1e4dfce
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #495346, `boost189.override { patches = ...; }` does not work as expected.
---
 pkgs/development/libraries/boost/1.89.nix    | 10 +---------
 pkgs/development/libraries/boost/generic.nix |  5 ++++-
 2 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/boost/1.89.nix b/pkgs/development/libraries/boost/1.89.nix
index feee8d7e4402..4a6611faa3af 100644
--- a/pkgs/development/libraries/boost/1.89.nix
+++ b/pkgs/development/libraries/boost/1.89.nix
@@ -1,10 +1,4 @@
-{
-  lib,
-  stdenv,
-  callPackage,
-  fetchurl,
-  ...
-}@args:
+{ callPackage, fetchurl, ... }@args:
 
 callPackage ./generic.nix (
   args
@@ -21,7 +15,5 @@ callPackage ./generic.nix (
       # SHA256 from http://www.boost.org/users/history/version_1_89_0.html
       sha256 = "85a33fa22621b4f314f8e85e1a5e2a9363d22e4f4992925d4bb3bc631b5a0c7a";
     };
-
-    patches = lib.optional stdenv.hostPlatform.isCygwin ./Fix-cygwin-build-189.patch;
   }
 )
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 0c5c41b0eb16..09e6aa28c567 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -258,7 +258,10 @@ stdenv.mkDerivation {
     ]
     ++ lib.optional (
       stdenv.hostPlatform.isCygwin && lib.versionAtLeast version "1.87" && lib.versionOlder version "1.88"
-    ) ./Fix-cygwin-build-187.patch;
+    ) ./Fix-cygwin-build-187.patch
+    ++ lib.optional (
+      stdenv.hostPlatform.isCygwin && lib.versionAtLeast version "1.89" && lib.versionOlder version "1.90"
+    ) ./Fix-cygwin-build-189.patch;
 
   meta = {
     homepage = "http://boost.org/";
