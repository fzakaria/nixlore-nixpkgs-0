From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flac: allow for disabling docs build
Date: Tue, 29 Sep 2026 03:14:18 +0000
Message-ID: <568096.patch.03f628c3a8c2@nixpkgs.nixlore.dev>
In-Reply-To: <568096@nixpkgs.nixlore.dev>
References: <568096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568096/commits/03f628c3a8c28c01a78b96df062c7dbeca232321
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 673623fe220848e0f37562c62599e4414a07f00d)
---
 pkgs/by-name/fl/flac/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
index 1c977e815837..acf0d3fb8d6d 100644
--- a/pkgs/by-name/fl/flac/package.nix
+++ b/pkgs/by-name/fl/flac/package.nix
@@ -10,6 +10,7 @@
   pkg-config,
   stdenv,
   versionCheckHook,
+  enableDocs ? true,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "flac";
@@ -27,14 +28,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    pkg-config
+  ] ++ lib.optionals enableDocs [
     doxygen
     graphviz
-    pkg-config
   ];
 
   buildInputs = [ libogg ];
 
-  cmakeFlags = lib.optionals (!stdenv.hostPlatform.isStatic) [
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_DOCS" enableDocs)
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isStatic) [
     "-DBUILD_SHARED_LIBS=ON"
   ];
 
