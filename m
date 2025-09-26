From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] veloren: add wayland dependency
Date: Fri, 26 Sep 2025 06:25:23 +0000
Message-ID: <446250.patch.0b34dae479ca@nixpkgs.nixlore.dev>
In-Reply-To: <446250@nixpkgs.nixlore.dev>
References: <446250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446250/commits/0b34dae479caf7f988f0770662cfd8d05e99b1f1
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veloren/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
index 33dfbb07240f..074f0d772e97 100644
--- a/pkgs/by-name/ve/veloren/package.nix
+++ b/pkgs/by-name/ve/veloren/package.nix
@@ -14,6 +14,7 @@
   libXi,
   libXcursor,
   libXrandr,
+  wayland,
   stdenv,
 }:
 
@@ -90,7 +91,7 @@ rustPlatform.buildRustPackage {
   doCheck = false;
 
   appendRunpaths = [
-    (lib.makeLibraryPath
+    (lib.makeLibraryPath (
       [
         libX11
         libXi
@@ -98,7 +99,10 @@ rustPlatform.buildRustPackage {
         libXrandr
         vulkan-loader
       ]
-    )
+      ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform wayland) [
+        wayland
+      ]
+    ))
   ];
 
   postInstall = ''
