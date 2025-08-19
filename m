From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dart.file_picker: update
Date: Tue, 19 Aug 2025 03:47:06 +0000
Message-ID: <434899.patch.43a812f42813@nixpkgs.nixlore.dev>
In-Reply-To: <434899@nixpkgs.nixlore.dev>
References: <434899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434899/commits/43a812f428131183d4856ec44045c6d2f4247e1e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/package-source-builders/file_picker/default.nix   | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/file_picker/default.nix b/pkgs/development/compilers/dart/package-source-builders/file_picker/default.nix
index 11b541507e04..ca15844f3c21 100644
--- a/pkgs/development/compilers/dart/package-source-builders/file_picker/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/file_picker/default.nix
@@ -1,18 +1,19 @@
 {
+  lib,
   stdenv,
   zenity,
 }:
 
 { version, src, ... }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "file_picker";
   inherit version src;
   inherit (src) passthru;
 
-  postPatch = ''
+  postPatch = lib.optionalString (lib.versionOlder version "10.3.0") ''
     substituteInPlace lib/src/linux/file_picker_linux.dart \
-        --replace-fail "isExecutableOnPath('zenity')" "'${zenity}/bin/zenity'"
+        --replace-fail "isExecutableOnPath('zenity')" "'${lib.getExe zenity}'"
   '';
 
   installPhase = ''
