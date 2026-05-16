From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] build-support/cmake: refactor out systemName function for setting CMAKE_SYSTEM_NAME
Date: Sat, 16 May 2026 14:47:25 +0000
Message-ID: <520956.patch.1d46c9dc030d@nixpkgs.nixlore.dev>
In-Reply-To: <520956@nixpkgs.nixlore.dev>
References: <520956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520956/commits/1d46c9dc030d6ef3e3305c9362822ccfa32e407a
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/lib/cmake.nix | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/lib/cmake.nix b/pkgs/build-support/lib/cmake.nix
index f495f3d1d6bf..a1a88d29ad2c 100644
--- a/pkgs/build-support/lib/cmake.nix
+++ b/pkgs/build-support/lib/cmake.nix
@@ -1,22 +1,20 @@
 { stdenv, lib }:
 
 let
-  inherit (lib)
-    findFirst
-    isString
-    optional
-    optionals
-    ;
+  inherit (lib) optionals;
+  systemName =
+    platform:
+    with platform;
+    if isCygwin then
+      "CYGWIN"
+    else if isRedox then
+      "Generic"
+    else
+      uname.system;
 
   cmakeFlags' = optionals (stdenv.hostPlatform != stdenv.buildPlatform) (
     [
-      "-DCMAKE_SYSTEM_NAME=${
-        findFirst isString "Generic" (
-          # uname -s is CYGWIN_NT[...] on cygwin, but cmake expects CYGWIN
-          optional (stdenv.hostPlatform.isCygwin) "CYGWIN"
-          ++ optional (!stdenv.hostPlatform.isRedox) stdenv.hostPlatform.uname.system
-        )
-      }"
+      "-DCMAKE_SYSTEM_NAME=${systemName stdenv.hostPlatform}"
     ]
     ++ optionals (stdenv.hostPlatform.uname.processor != null) [
       "-DCMAKE_SYSTEM_PROCESSOR=${stdenv.hostPlatform.uname.processor}"
