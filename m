From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xrizer: support aarch64-linux and i686-linux
Date: Fri, 12 Sep 2025 17:45:16 +0000
Message-ID: <442427.patch.f97c3af42d7c@nixpkgs.nixlore.dev>
In-Reply-To: <442427@nixpkgs.nixlore.dev>
References: <442427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442427/commits/f97c3af42d7c5bfc07503800e96d73dcee48c57f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 9e72d5556bd14477bc41951132f7c93eb4b23f94)
---
 pkgs/by-name/xr/xrizer/package.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
index fd53cea749ca..40796824ac14 100644
--- a/pkgs/by-name/xr/xrizer/package.nix
+++ b/pkgs/by-name/xr/xrizer/package.nix
@@ -10,6 +10,7 @@
   rustPlatform,
   shaderc,
   vulkan-loader,
+  stdenv,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "xrizer";
@@ -52,10 +53,18 @@ rustPlatform.buildRustPackage rec {
   '';
 
   postInstall = ''
-    mkdir -p $out/lib/xrizer/bin/linux64
-    ln -s "$out/lib/libxrizer.so" "$out/lib/xrizer/bin/linux64/vrclient.so"
+    mkdir -p $out/lib/xrizer/$platformPath
+    ln -s "$out/lib/libxrizer.so" "$out/lib/xrizer/$platformPath/vrclient.so"
   '';
 
+  platformPath =
+    {
+      "aarch64-linux" = "bin/linuxarm64";
+      "i686-linux" = "bin";
+      "x86_64-linux" = "bin/linux64";
+    }
+    ."${stdenv.hostPlatform.system}";
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -63,9 +72,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/Supreeeme/xrizer";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ Scrumplex ];
-    # TODO: support more systems
-    # To do so, we need to map systems to the format openvr expects.
-    # i.e. x86_64-linux -> linux64, aarch64-linux -> linuxarm64
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+      "aarch64-linux"
+    ];
   };
 }
