From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] openafs: Reorder attributes
Date: Sun, 06 Dec 2026 22:05:27 +0000
Message-ID: <598487.patch.28360b4edc4a@nixpkgs.nixlore.dev>
In-Reply-To: <598487@nixpkgs.nixlore.dev>
References: <598487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598487/commits/28360b4edc4ab6682e42e221a1b27c540cd6ae1f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 14dc74090c09f7a503696ef0dc57df5c2e7fdac9)
---
 pkgs/by-name/op/openafs/package.nix | 35 +++++++++++++++--------------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/op/openafs/package.nix b/pkgs/by-name/op/openafs/package.nix
index 5b1ba5df8811..76f915356a7c 100644
--- a/pkgs/by-name/op/openafs/package.nix
+++ b/pkgs/by-name/op/openafs/package.nix
@@ -28,7 +28,22 @@ with (import ./srcs.nix { inherit fetchurl; });
 
 stdenv.mkDerivation {
   pname = "openafs";
-  inherit version srcs;
+  inherit version;
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+    "doc"
+  ]
+  ++ lib.optional withDevdoc "devdoc";
+
+  inherit srcs;
+  patches = [
+    ./bosserver.patch
+    ./cross-build.patch
+  ]
+  ++ lib.optional withTsm ./tsmbac.patch;
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
@@ -48,20 +63,6 @@ stdenv.mkDerivation {
 
   buildInputs = [ libkrb5 ] ++ lib.optional withNcurses ncurses;
 
-  patches = [
-    ./bosserver.patch
-    ./cross-build.patch
-  ]
-  ++ lib.optional withTsm ./tsmbac.patch;
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-    "doc"
-  ]
-  ++ lib.optional withDevdoc "devdoc";
-
   enableParallelBuilding = false;
 
   setOutputFlags = false;
@@ -80,6 +81,8 @@ stdenv.mkDerivation {
   ++ lib.optional withTsm "--enable-tivoli-tsm"
   ++ lib.optional (!withNcurses) "--disable-gtx";
 
+  buildFlags = [ "all_nolibafs" ];
+
   preConfigure = ''
     patchShebangs .
     for i in ./doc/xml/{AdminGuide,QuickStartUnix,UserGuide}/*000.xml; do
@@ -93,8 +96,6 @@ stdenv.mkDerivation {
     export XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I${tsm-client}/opt/tivoli/tsm/client/api/bin64/sample -DXBSA_TSMLIB=\\\"${tsm-client}/lib64/libApiTSM64.so\\\""
   '';
 
-  buildFlags = [ "all_nolibafs" ];
-
   postBuild = ''
     for d in doc/xml/{AdminGuide,QuickStartUnix,UserGuide}; do
       make -C "''${d}" index.html
