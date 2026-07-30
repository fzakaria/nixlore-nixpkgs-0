From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sqlite3_flutter_libs: only copy CMakeLists.txt for versions < 0.6.0
Date: Thu, 30 Jul 2026 05:34:01 +0000
Message-ID: <547308.patch.332d07adfef1@nixpkgs.nixlore.dev>
In-Reply-To: <547308@nixpkgs.nixlore.dev>
References: <547308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547308/commits/332d07adfef10432f6de7a261a3928558d90298e
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-source-builders/sqlite3_flutter_libs/default.nix   | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix
index 7584e0c1eeae..1a25574fe992 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
 }:
 
@@ -9,7 +10,7 @@ stdenv.mkDerivation {
   inherit version src;
   inherit (src) passthru;
 
-  postPatch = ''
+  postPatch = lib.optionalString (lib.versionOlder version "0.6.0") ''
     cp ${./CMakeLists.txt} linux/CMakeLists.txt
   '';
 
