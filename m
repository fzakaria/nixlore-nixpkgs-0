From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libid3tag: enable structuredAttrs, modernize
Date: Thu, 10 Dec 2026 12:38:56 +0000
Message-ID: <600328.patch.401b411668b6@nixpkgs.nixlore.dev>
In-Reply-To: <600328@nixpkgs.nixlore.dev>
References: <600328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600328/commits/401b411668b663c5572cb313117645bda4e00b01
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new CMake test exposed that zlib needs to be propagated.
---
 pkgs/by-name/li/libid3tag/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libid3tag/package.nix b/pkgs/by-name/li/libid3tag/package.nix
index 51cae4dba3e0..dc76b382e2bf 100644
--- a/pkgs/by-name/li/libid3tag/package.nix
+++ b/pkgs/by-name/li/libid3tag/package.nix
@@ -5,6 +5,7 @@
   cmake,
   gperf,
   zlib,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromCodeberg {
     owner = "tenacityteam";
     repo = "libid3tag";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-v3tvZmQE6G8Xsk+eluVtlou0Nyhyaisv0UclivQBi28=";
   };
 
@@ -35,15 +36,28 @@ stdenv.mkDerivation (finalAttrs: {
     gperf
   ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
     zlib
   ];
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  __structuredAttrs = true;
+
   meta = {
     description = "ID3 tag manipulation library";
     homepage = "https://codeberg.org/tenacityteam/libid3tag";
     license = lib.licenses.gpl2Plus;
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "id3tag" ];
+    cmakeConfigModules = [ "id3tag" ];
   };
 })
