From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] etlegacy-unwrapped: cleanup, remove obsolete things, restore `fakeGit`
Date: Tue, 30 Sep 2025 21:30:42 +0000
Message-ID: <447586.patch.8bfb8877e3ea@nixpkgs.nixlore.dev>
In-Reply-To: <447586@nixpkgs.nixlore.dev>
References: <447586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447586/commits/8bfb8877e3ea7ad1d405eac0470dc4de9b875ef0
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/et/etlegacy-unwrapped/package.nix | 24 +++++--------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/et/etlegacy-unwrapped/package.nix b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
index bbe6bf7e13fb..86e0ad202eb4 100644
--- a/pkgs/by-name/et/etlegacy-unwrapped/package.nix
+++ b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
@@ -1,13 +1,10 @@
 {
   lib,
   stdenv,
-  writeShellApplication,
+  writeScriptBin,
   fetchFromGitHub,
   cjson,
   cmake,
-  git,
-  makeBinaryWrapper,
-  unzip,
   curl,
   freetype,
   glew,
@@ -25,15 +22,11 @@
 }:
 let
   version = "2.83.2";
-  fakeGit = writeShellApplication {
-    name = "git";
-
-    text = ''
-      if [ "$1" = "describe" ]; then
-        echo "${version}"
-      fi
-    '';
-  };
+  fakeGit = writeScriptBin "git" ''
+    if [ "$1" = "describe" ]; then
+      echo "${version}"
+    fi
+  '';
 in
 stdenv.mkDerivation {
   pname = "etlegacy-unwrapped";
@@ -51,9 +44,6 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     cmake
     fakeGit
-    git
-    makeBinaryWrapper
-    unzip
   ];
 
   buildInputs = [
@@ -102,8 +92,6 @@ stdenv.mkDerivation {
     (lib.cmakeFeature "INSTALL_DEFAULT_BINDIR" "${placeholder "out"}/bin")
   ];
 
-  hardeningDisable = [ "fortify" ];
-
   meta = {
     description = "ET: Legacy is an open source project based on the code of Wolfenstein: Enemy Territory which was released in 2010 under the terms of the GPLv3 license";
     homepage = "https://etlegacy.com";
