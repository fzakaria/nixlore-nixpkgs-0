From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openafs: refactor derivation
Date: Tue, 17 Feb 2026 17:11:30 +0000
Message-ID: <491442.patch.e392ae488132@nixpkgs.nixlore.dev>
In-Reply-To: <491442@nixpkgs.nixlore.dev>
References: <491442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491442/commits/e392ae4881324f001f8b7cb4b8cfef15d4b7591e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openafs/package.nix | 22 +++++++++-------------
 pkgs/top-level/linux-kernels.nix    |  2 +-
 2 files changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/op/openafs/package.nix b/pkgs/by-name/op/openafs/package.nix
index d3b1630a7773..287a78cbad5f 100644
--- a/pkgs/by-name/op/openafs/package.nix
+++ b/pkgs/by-name/op/openafs/package.nix
@@ -14,7 +14,6 @@
   libkrb5,
   libxslt,
   docbook_xsl,
-  file,
   docbook_xml_dtd_43,
   libtool_2,
   withDevdoc ? false,
@@ -27,10 +26,7 @@
 }:
 
 with (import ./srcs.nix { inherit fetchurl; });
-let
-  inherit (lib) optional optionalString optionals;
 
-in
 stdenv.mkDerivation {
   pname = "openafs";
   inherit version srcs;
@@ -46,18 +42,18 @@ stdenv.mkDerivation {
     which
     bison
   ]
-  ++ optionals withDevdoc [
+  ++ lib.optionals withDevdoc [
     doxygen
     dblatex
   ];
 
-  buildInputs = [ libkrb5 ] ++ optional withNcurses ncurses;
+  buildInputs = [ libkrb5 ] ++ lib.optional withNcurses ncurses;
 
   patches = [
     ./bosserver.patch
     ./cross-build.patch
   ]
-  ++ optional withTsm ./tsmbac.patch;
+  ++ lib.optional withTsm ./tsmbac.patch;
 
   outputs = [
     "out"
@@ -65,7 +61,7 @@ stdenv.mkDerivation {
     "man"
     "doc"
   ]
-  ++ optional withDevdoc "devdoc";
+  ++ lib.optional withDevdoc "devdoc";
 
   enableParallelBuilding = false;
 
@@ -98,12 +94,12 @@ stdenv.mkDerivation {
       "--disable-kernel-module"
       "--disable-fuse-client"
       "--with-docbook-stylesheets=${docbook_xsl}/share/xml/docbook-xsl"
-      ${optionalString withTsm "--enable-tivoli-tsm"}
-      ${optionalString (!withNcurses) "--disable-gtx"}
+      ${lib.optionalString withTsm "--enable-tivoli-tsm"}
+      ${lib.optionalString (!withNcurses) "--disable-gtx"}
       "--disable-linux-d_splice-alias-extra-iput"
     )
   ''
-  + optionalString withTsm ''
+  + lib.optionalString withTsm ''
     export XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I${tsm-client}/opt/tivoli/tsm/client/api/bin64/sample -DXBSA_TSMLIB=\\\"${tsm-client}/lib64/libApiTSM64.so\\\""
   '';
 
@@ -114,7 +110,7 @@ stdenv.mkDerivation {
       make -C "''${d}" index.html
     done
   ''
-  + optionalString withDevdoc ''
+  + lib.optionalString withDevdoc ''
     make dox
   '';
 
@@ -129,7 +125,7 @@ stdenv.mkDerivation {
 
     rm -r $out/lib/openafs
   ''
-  + optionalString withDevdoc ''
+  + lib.optionalString withDevdoc ''
     mkdir -p $devdoc/share/devhelp/openafs/doxygen
     cp -r doc/{pdf,protocol} $devdoc/share/devhelp/openafs
     cp -r doc/doxygen/output/html $devdoc/share/devhelp/openafs/doxygen
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index dd28c3df679b..42151b2f90bf 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -493,7 +493,7 @@ in
         rtw89 =
           if lib.versionOlder kernel.version "5.16" then callPackage ../os-specific/linux/rtw89 { } else null;
 
-        openafs_1_8 = callPackage ../servers/openafs/1.8/module.nix { };
+        openafs_1_8 = callPackage ../by-name/op/openafs/module.nix { };
         # Current stable release; don't backport release updates!
         openafs = openafs_1_8;
 
