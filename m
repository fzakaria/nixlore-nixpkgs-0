From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] sonic-pi: fix sema-unused-def-lambda-witharg-formal, unbreak
Date: Tue, 19 May 2026 13:12:19 +0000
Message-ID: <521940.patch.b735c7364900@nixpkgs.nixlore.dev>
In-Reply-To: <521940@nixpkgs.nixlore.dev>
References: <521940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521940/commits/b735c73649006956f41789341fbe33a46f65875a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/so/sonic-pi/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/so/sonic-pi/package.nix b/pkgs/by-name/so/sonic-pi/package.nix
index 1b9552f3e048..054ddb958d14 100644
--- a/pkgs/by-name/so/sonic-pi/package.nix
+++ b/pkgs/by-name/so/sonic-pi/package.nix
@@ -32,14 +32,15 @@
   gl3w,
   SDL2,
   fmt,
-}@args:
+}:
 
 let
-  ruby = args.ruby.withPackages (ps: [
+  rubyWithPackages = ruby.withPackages (ps: [
     ps.prime
     ps.racc
     ps.rake
     ps.rexml
+    ps.mutex_m
   ]);
 in
 
@@ -70,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
     cmake
     pkg-config
-    ruby
+    rubyWithPackages
     beamPackages.erlang
     beamPackages.elixir
     beamPackages.hex
@@ -89,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     crossguid
     reproc
     platform-folders
-    ruby
+    rubyWithPackages
     alsa-lib
     rtmidi
     boost
@@ -122,6 +123,10 @@ stdenv.mkDerivation (finalAttrs: {
   # Fix shebangs on files in app and bin scripts
   postPatch = ''
     patchShebangs app bin
+    # Boost 1.89.0 removed the compiled 'system' component (it is now header-only).
+    # Strip it from CMakeLists so find_package and target_link_libraries don't fail.
+    find . -type f -name "CMakeLists.txt" -exec sed -i '/find_package.*Boost/ s/\bsystem\b//g' {} +
+    find . -type f -name "CMakeLists.txt" -exec sed -i 's/Boost::system//g' {} +
   '';
 
   preConfigure =
@@ -210,7 +215,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapQtApp $out/bin/sonic-pi \
       --prefix PATH : ${
         lib.makeBinPath [
-          ruby
+          rubyWithPackages
           supercollider-with-sc3-plugins
           jack2
           jack-example-tools
@@ -225,7 +230,7 @@ stdenv.mkDerivation (finalAttrs: {
         --inherit-argv0 \
         --prefix PATH : ${
           lib.makeBinPath [
-            ruby
+            rubyWithPackages
             supercollider-with-sc3-plugins
             jack2
             jack-example-tools
@@ -274,6 +279,5 @@ stdenv.mkDerivation (finalAttrs: {
       sohalt
     ];
     platforms = lib.platforms.linux;
-    broken = true;
   };
 })
