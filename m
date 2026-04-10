From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tclPackages.tkimg: 623 -> 2.1.1
Date: Fri, 10 Apr 2026 11:56:35 +0000
Message-ID: <508586.patch.f6255687742b@nixpkgs.nixlore.dev>
In-Reply-To: <508586@nixpkgs.nixlore.dev>
References: <508586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508586/commits/f6255687742bea17e7c4d1a21f573b36b37335d7
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use actual version instead of svn revision
---
 .../tcl-modules/by-name/tk/tkimg/package.nix        | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix b/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
index 9eca47fedb46..1844af448d08 100644
--- a/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
@@ -1,20 +1,20 @@
 {
   lib,
-  fetchsvn,
+  fetchzip,
   tcl,
   tcllib,
   tk,
   libx11,
+  zlib,
 }:
 
 tcl.mkTclDerivation rec {
   pname = "tkimg";
-  version = "623";
+  version = "2.1.1";
 
-  src = fetchsvn {
-    url = "svn://svn.code.sf.net/p/tkimg/code/trunk";
-    rev = version;
-    sha256 = "sha256-6GlkqYxXmMGjiJTZS2fQNVSimcKc1BZ/lvzvtkhty+o=";
+  src = fetchzip {
+    url = "mirror://sourceforge/tkimg/tkimg/Img-${version}.tar.gz";
+    hash = "sha256-TRtE2/BVrYgkdKtbF06UjLvokokgLGQ/EKDLxhz2Ckw=";
   };
 
   configureFlags = [
@@ -26,6 +26,7 @@ tcl.mkTclDerivation rec {
   buildInputs = [
     libx11
     tcllib
+    zlib
   ];
 
   meta = {
