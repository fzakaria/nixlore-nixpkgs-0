From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bstone: fix dependencies
Date: Thu, 28 May 2026 01:36:53 +0000
Message-ID: <525084.patch.e6241842dc10@nixpkgs.nixlore.dev>
In-Reply-To: <525084@nixpkgs.nixlore.dev>
References: <525084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525084/commits/e6241842dc107531da8fc81060dabf73c524e6bd
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bstone/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bs/bstone/package.nix b/pkgs/by-name/bs/bstone/package.nix
index bccd35a0b33c..d5b191ce1916 100644
--- a/pkgs/by-name/bs/bstone/package.nix
+++ b/pkgs/by-name/bs/bstone/package.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   sdl2-compat,
   vulkan-loader,
+  openal,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,7 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     sdl2-compat
-    vulkan-loader
   ];
 
   postInstall = ''
@@ -35,7 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
     mv $out/*.txt $out/share/bibendovsky/bstone
 
     wrapProgram $out/bin/bstone \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          openal
+          vulkan-loader
+        ]
+      }
   '';
 
   meta = {
