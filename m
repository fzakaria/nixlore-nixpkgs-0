From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/31] snap7: switch to `fetchurl` and `_7zz` with unpack in build
Date: Mon, 20 Apr 2026 18:54:29 +0000
Message-ID: <511832.patch.8f39c6068396@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/8f39c606839688b78bd56e60ca5442ea83b90597
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snap7/package.nix | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sn/snap7/package.nix b/pkgs/by-name/sn/snap7/package.nix
index 193be499b004..950dd41e1159 100644
--- a/pkgs/by-name/sn/snap7/package.nix
+++ b/pkgs/by-name/sn/snap7/package.nix
@@ -1,22 +1,17 @@
 {
   stdenv,
   lib,
-  fetchzip,
-  p7zip,
+  fetchurl,
+  _7zz,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snap7";
   version = "1.4.2";
 
-  src = fetchzip {
+  src = fetchurl {
     url = "mirror://sourceforge/snap7/${finalAttrs.version}/snap7-full-${finalAttrs.version}.7z";
-    sha256 = "1n5gs8bwb6g9vfllf3x12r5yzqzapmlq1bmc6hl854b8vkg30y8c";
-    postFetch = ''
-      ${p7zip}/bin/7z x $downloadedFile
-      mkdir $out
-      cp -r snap7-full-${finalAttrs.version}/* $out/
-    '';
+    hash = "sha256-H0JwzehoSVd3ChCh0xHCJuZw2VicaYQakBLoGPe5+A4=";
   };
 
   outputs = [
@@ -25,16 +20,22 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
+  nativeBuildInputs = [
+    _7zz
+  ];
+
   makefile = "x86_64_linux.mk";
-  makeFlags = [ "LibInstall=$(out)/lib" ];
+  makeFlags = [
+    "-C build/unix"
+    "LibInstall=$(out)/lib"
+  ];
 
-  preBuild = "cd build/unix";
   preInstall = ''
     mkdir -p $out/lib
     mkdir -p $dev/include
     mkdir -p $doc/share
-    cp $src/examples/cpp/snap7.h $dev/include
-    cp -r $src/doc $doc/share/
+    cp examples/cpp/snap7.h $dev/include
+    cp -r doc $doc/share/
   '';
 
   meta = {
