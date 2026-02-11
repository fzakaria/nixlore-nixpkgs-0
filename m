From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulk_extractor: fix build, move off of Python310
Date: Wed, 11 Feb 2026 15:04:00 +0000
Message-ID: <489434.patch.2df2932c29ed@nixpkgs.nixlore.dev>
In-Reply-To: <489434@nixpkgs.nixlore.dev>
References: <489434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489434/commits/2df2932c29edad15a43c14cd188aa3f93bc4006e
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulk_extractor/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bu/bulk_extractor/package.nix b/pkgs/by-name/bu/bulk_extractor/package.nix
index 46f875dce6f4..0ca619e0431e 100644
--- a/pkgs/by-name/bu/bulk_extractor/package.nix
+++ b/pkgs/by-name/bu/bulk_extractor/package.nix
@@ -10,7 +10,7 @@
   openssl,
   zlib,
   pkg-config,
-  python310,
+  python3,
   re2,
 }:
 
@@ -26,10 +26,19 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  # Fix gcc15 build failures due to missing <cstdint>
+  # Tracking: https://github.com/NixOS/nixpkgs/issues/475479
+  postPatch = ''
+    sed -i '1i #include <cstdint>' src/exif_entry.h
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/be20_api/feature_recorder_set.cpp --replace-fail '#warn ' '#warning '
+  '';
+
   enableParallelBuilding = true;
   nativeBuildInputs = [
     pkg-config
-    python310
+    python3
     autoreconfHook
   ];
   buildInputs = [
@@ -48,10 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     aclocal -I m4
   '';
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace src/be20_api/feature_recorder_set.cpp --replace-fail '#warn ' '#warning '
-  '';
-
   meta = {
     description = "Digital forensics tool for extracting information from file systems";
     longDescription = ''
