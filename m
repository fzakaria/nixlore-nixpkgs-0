From: "Alex Spaulding" <aspauldingcode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] plugin-playground: bump to 2d15274 and rename app
Date: Tue, 23 Jun 2026 03:35:16 +0000
Message-ID: <534452.patch.ac1cdd8e222d@nixpkgs.nixlore.dev>
In-Reply-To: <534452@nixpkgs.nixlore.dev>
References: <534452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534452/commits/ac1cdd8e222d53c374a473356bb1b8362058568e
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plugin-playground/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plugin-playground/package.nix b/pkgs/by-name/pl/plugin-playground/package.nix
index 540623028432..ee9374f3a110 100644
--- a/pkgs/by-name/pl/plugin-playground/package.nix
+++ b/pkgs/by-name/pl/plugin-playground/package.nix
@@ -9,6 +9,7 @@
   rustc,
   corrosion,
   apple-sdk_15,
+  git,
 }:
 
 let
@@ -26,8 +27,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "CoreBedtime";
     repo = "playground";
-    rev = "72d411df1a6c9c0770698b99d4f757e4bc69871e";
-    hash = "sha256-+Q4tizoQIidGm23sKeR+prJWRA4wspEt3pC112yrgrQ=";
+    rev = "2d152742a8419060c201851e94763ff16ce1969e";
+    hash = "sha256-tfT0Oo2FqxYXqsSrZw5dh7eVDHxIyV2ndVcxfdOwWNk=";
   };
 
   strictDeps = true;
@@ -40,6 +41,7 @@ stdenv.mkDerivation {
     cargo
     rustc
     corrosion
+    git
   ];
 
   buildInputs = [
@@ -67,12 +69,14 @@ stdenv.mkDerivation {
   cmakeFlags = [
     "-DBUILD_CONFIGURATOR=ON"
     "-DFETCHCONTENT_SOURCE_DIR_SLINT=../slintSrc"
+    "-DFETCHCONTENT_SOURCE_DIR_CORROSION=${corrosion.src}"
   ];
 
   postInstall = ''
     rm -rf $out/include
     rm -rf $out/lib
     rm -f $out/bin/slint-compiler
+    mv $out/Applications/configurator.app "$out/Applications/Plugin Playground.app"
   '';
 
   meta = {
