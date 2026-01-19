From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xrizer: refactor platforms
Date: Mon, 19 Jan 2026 18:44:53 +0000
Message-ID: <481729.patch.5f63076c6418@nixpkgs.nixlore.dev>
In-Reply-To: <481729@nixpkgs.nixlore.dev>
References: <481729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481729/commits/5f63076c6418efb5aefb0c90969b68f8b440451e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids repeating the platform list

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 842d69961fd3c79f8640a9d2c8a26f224b765860)
---
 pkgs/by-name/xr/xrizer/package.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
index fd8cdf9a12fb..4938567012b6 100644
--- a/pkgs/by-name/xr/xrizer/package.nix
+++ b/pkgs/by-name/xr/xrizer/package.nix
@@ -12,6 +12,13 @@
   vulkan-loader,
   stdenv,
 }:
+let
+  platformPaths = {
+    "aarch64-linux" = "bin/linuxarm64";
+    "i686-linux" = "bin";
+    "x86_64-linux" = "bin/linux64";
+  };
+in
 rustPlatform.buildRustPackage rec {
   pname = "xrizer";
   version = "0.4";
@@ -58,13 +65,7 @@ rustPlatform.buildRustPackage rec {
     mv "$out/lib/libxrizer.so" "$out/lib/xrizer/$platformPath/vrclient.so"
   '';
 
-  platformPath =
-    {
-      "aarch64-linux" = "bin/linuxarm64";
-      "i686-linux" = "bin";
-      "x86_64-linux" = "bin/linux64";
-    }
-    ."${stdenv.hostPlatform.system}";
+  platformPath = platformPaths."${stdenv.hostPlatform.system}";
 
   passthru.updateScript = nix-update-script { };
 
@@ -73,10 +74,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/Supreeeme/xrizer";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ Scrumplex ];
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-      "aarch64-linux"
-    ];
+    platforms = builtins.attrNames platformPaths;
   };
 }
