From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fwts: 25.09.00 -> 26.07.00
Date: Mon, 30 Mar 2026 17:57:40 +0000
Message-ID: <505060.patch.2b3072b66ad2@nixpkgs.nixlore.dev>
In-Reply-To: <505060@nixpkgs.nixlore.dev>
References: <505060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505060/commits/2b3072b66ad2339e79eb354c8d319169859c6c50
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The url changed since it wasn't acessible
and the wiki did recommend this url,
---
 pkgs/os-specific/linux/fwts/default.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/os-specific/linux/fwts/default.nix b/pkgs/os-specific/linux/fwts/default.nix
index 413833c51755..1b71fd352576 100644
--- a/pkgs/os-specific/linux/fwts/default.nix
+++ b/pkgs/os-specific/linux/fwts/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchzip,
+  fetchFromGitHub,
   autoreconfHook,
   pkg-config,
   glib,
@@ -19,16 +19,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fwts";
-  version = "25.09.00";
+  version = "26.07.00";
 
-  src = fetchzip {
-    url = "https://fwts.ubuntu.com/release/fwts-V${finalAttrs.version}.tar.gz";
-    hash = "sha256-OJI2O9MptckmGj4rTrh9haIGaXJOO3er59yIorbgSVw=";
-    stripRoot = false;
+  src = fetchFromGitHub {
+    owner = "fwts";
+    repo = "fwts";
+    rev = "V${finalAttrs.version}";
+    hash = "sha256-82rk3yOvQCBfq833xiD82QParDJi8voszMGp47UR0qk=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/fwts-${finalAttrs.version}";
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -57,10 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/lib/src/fwts_devicetree.c \
                       src/devicetree/dt_base/dt_base.c \
       --replace-fail "dtc -I" "${dtc}/bin/dtc -I"
-
-    # libfwts uses gzopen/gzclose/gzgets but does not link zlib.
-    substituteInPlace src/lib/src/Makefile.am \
-      --replace-fail "-lm -lpthread -lbsd" "-lm -lpthread -lbsd -lz"
   '';
 
   enableParallelBuilding = true;
