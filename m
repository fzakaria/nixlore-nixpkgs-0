From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonic-pi: fix sema-unused-def-lambda-witharg-formal, fix boost error
Date: Mon, 06 Apr 2026 16:43:29 +0000
Message-ID: <507315.patch.0015c94e0ec6@nixpkgs.nixlore.dev>
In-Reply-To: <507315@nixpkgs.nixlore.dev>
References: <507315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507315/commits/0015c94e0ec611fb94a75cc98ca9a1ced81404ac
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonic-pi/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/sonic-pi/package.nix b/pkgs/by-name/so/sonic-pi/package.nix
index 1b9552f3e048..1b84b4875c58 100644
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
+  rubyEnv = ruby.withPackages (ps: [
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
+    rubyEnv
     beamPackages.erlang
     beamPackages.elixir
     beamPackages.hex
@@ -122,6 +123,10 @@ stdenv.mkDerivation (finalAttrs: {
   # Fix shebangs on files in app and bin scripts
   postPatch = ''
     patchShebangs app bin
+
+    # Boost 1.89+ dropped the dummy compiled boost_system library.
+    # We need to remove references to it so CMake doesn't fail.
+    sed -i 's/COMPONENTS filesystem system thread/COMPONENTS filesystem thread/g' app/api/CMakeLists.txt
   '';
 
   preConfigure =
