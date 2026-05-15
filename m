From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudcompare: fix build
Date: Fri, 15 May 2026 10:51:46 +0000
Message-ID: <520391.patch.403b6dbc02bc@nixpkgs.nixlore.dev>
In-Reply-To: <520391@nixpkgs.nixlore.dev>
References: <520391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520391/commits/403b6dbc02bc6f8e8ef6f4a6c0ffa4a853f7f516
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudcompare/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/cl/cloudcompare/package.nix b/pkgs/by-name/cl/cloudcompare/package.nix
index 38a7216723ad..a736269cf28a 100644
--- a/pkgs/by-name/cl/cloudcompare/package.nix
+++ b/pkgs/by-name/cl/cloudcompare/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   makeDesktopItem,
   copyDesktopItems,
   cmake,
@@ -32,6 +33,14 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    # https://github.com/CloudCompare/CloudCompare/pull/2208
+    (fetchpatch2 {
+      url = "https://github.com/CloudCompare/CloudCompare/commit/8e1c0562a7c19fd26ccd0c23bb05fb7c36980e0c.patch?full_index=1";
+      hash = "sha256-DARxLiRjcBJEo63o92ujjxBU42Y8CY2c7px8Y9UD5A4=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     eigen # header-only
@@ -71,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DPLUGIN_IO_QE57=ON"
     "-DPLUGIN_IO_QFBX=OFF" # Autodesk FBX SDK is gratis+proprietary; not packaged in nixpkgs
     "-DPLUGIN_IO_QLAS=ON" # required for .las/.laz support
+    "-DLASZIP_INCLUDE_DIR=${lib.getInclude laszip}/include/laszip"
     "-DPLUGIN_IO_QPHOTOSCAN=ON"
     "-DPLUGIN_IO_QRDB=OFF" # Riegl rdblib is proprietary; not packaged in nixpkgs
 
