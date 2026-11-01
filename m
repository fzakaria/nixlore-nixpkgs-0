From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockatrice: 3.0.0 -> 3.1.2
Date: Sun, 01 Nov 2026 17:55:15 +0000
Message-ID: <581857.patch.999162441802@nixpkgs.nixlore.dev>
In-Reply-To: <581857@nixpkgs.nixlore.dev>
References: <581857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581857/commits/999162441802bd0fa5821aaa75354f7802194b7c
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream uses Qt 6 now, and works fine with the latest protobuf.
---
 pkgs/by-name/co/cockatrice/package.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/co/cockatrice/package.nix b/pkgs/by-name/co/cockatrice/package.nix
index a7420fd71091..c6d45cf3c561 100644
--- a/pkgs/by-name/co/cockatrice/package.nix
+++ b/pkgs/by-name/co/cockatrice/package.nix
@@ -1,36 +1,33 @@
 {
   lib,
   stdenv,
-  qt5,
+  qt6,
   fetchFromGitHub,
   cmake,
-  protobuf_21,
+  protobuf,
 }:
-let
-  protobuf = protobuf_21;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cockatrice";
-  version = "2026-05-08-Release-3.0.0";
+  version = "2026-10-25-Release-3.1.2";
 
   src = fetchFromGitHub {
     owner = "Cockatrice";
     repo = "Cockatrice";
     rev = finalAttrs.version;
-    sha256 = "sha256-jLHGWtHbJTQ5Gefrnd8aUq1K3f2QzyE4YU5bW//gH4Y=";
+    sha256 = "sha256-yyvdg1PFdNnSGqXW37AebjA6sH3XadCBQI6AvdFwCPQ=";
   };
 
   nativeBuildInputs = [
     cmake
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    qt5.qtbase
-    qt5.qtmultimedia
+    qt6.qtbase
+    qt6.qtmultimedia
     protobuf
-    qt5.qttools
-    qt5.qtwebsockets
+    qt6.qttools
+    qt6.qtwebsockets
   ];
 
   meta = {
