From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] gimp: add man output
Date: Sat, 08 Nov 2025 22:27:42 +0000
Message-ID: <459885.patch.cb435e16c0b1@nixpkgs.nixlore.dev>
In-Reply-To: <459885@nixpkgs.nixlore.dev>
References: <459885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459885/commits/cb435e16c0b11c084ab4c6cf25359d258a9e817d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gimp/2.0/default.nix | 1 +
 pkgs/applications/graphics/gimp/default.nix     | 1 +
 pkgs/applications/graphics/gimp/wrapper.nix     | 6 ++++++
 3 files changed, 8 insertions(+)

diff --git a/pkgs/applications/graphics/gimp/2.0/default.nix b/pkgs/applications/graphics/gimp/2.0/default.nix
index c68a0b03d6a3..6e2d8ced22ed 100644
--- a/pkgs/applications/graphics/gimp/2.0/default.nix
+++ b/pkgs/applications/graphics/gimp/2.0/default.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [
     "out"
     "dev"
+    "man"
   ];
 
   src = fetchurl {
diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index c0f63b9f11f5..e419f1b06f9a 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "dev"
     "devdoc"
+    "man"
   ];
 
   src = fetchurl {
diff --git a/pkgs/applications/graphics/gimp/wrapper.nix b/pkgs/applications/graphics/gimp/wrapper.nix
index efac48c2f7e2..25deade8162f 100644
--- a/pkgs/applications/graphics/gimp/wrapper.nix
+++ b/pkgs/applications/graphics/gimp/wrapper.nix
@@ -25,6 +25,10 @@ let
 in
 symlinkJoin {
   name = "gimp-with-plugins-${gimp.version}";
+  outputs = [
+    "out"
+    "man"
+  ];
 
   paths = [ gimp ] ++ selectedPlugins;
 
@@ -41,6 +45,8 @@ symlinkJoin {
     for each in gimp gimp-console; do
       ln -sf "$each-${exeVersion}" $out/bin/$each
     done
+
+    ln -s ${gimp.man} $man
   '';
 
   inherit (gimp) meta;
