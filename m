From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] sdroxide: nixfmt
Date: Sun, 23 Aug 2026 21:18:45 +0000
Message-ID: <555859.patch.abd681bd8495@nixpkgs.nixlore.dev>
In-Reply-To: <555859@nixpkgs.nixlore.dev>
References: <555859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555859/commits/abd681bd8495cde39f003188ecdbafaf77500a02
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdroxide/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sd/sdroxide/package.nix b/pkgs/by-name/sd/sdroxide/package.nix
index 2e4d2b26a442..fd1551e98192 100644
--- a/pkgs/by-name/sd/sdroxide/package.nix
+++ b/pkgs/by-name/sd/sdroxide/package.nix
@@ -19,15 +19,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # HACK: the deep_filter crate include_bytes! from its workspace
   #  (but outside its directory) which fetchCargoVendor cannot handle
-  prePatch = let
-    model = fetchurl {
-      url = "https://github.com/Rikorose/DeepFilterNet/raw/978576aa8400552a4ce9730838c635aa30db5e61/models/DeepFilterNet3_onnx.tar.gz";
-      hash = "sha256-yU2R9wkRAByUbg+rtKqa3DcEX0WgO1YAjLDIJEy2NhY=";
-    };
-  in ''
-    mkdir ../sdroxide-1.5.0-vendor/source-git-0/models
-    ln -s ${model} ../sdroxide-1.5.0-vendor/source-git-0/models/DeepFilterNet3_onnx.tar.gz
-  '';
+  prePatch =
+    let
+      model = fetchurl {
+        url = "https://github.com/Rikorose/DeepFilterNet/raw/978576aa8400552a4ce9730838c635aa30db5e61/models/DeepFilterNet3_onnx.tar.gz";
+        hash = "sha256-yU2R9wkRAByUbg+rtKqa3DcEX0WgO1YAjLDIJEy2NhY=";
+      };
+    in
+    ''
+      mkdir ../sdroxide-1.5.0-vendor/source-git-0/models
+      ln -s ${model} ../sdroxide-1.5.0-vendor/source-git-0/models/DeepFilterNet3_onnx.tar.gz
+    '';
 
   cargoHash = "sha256-RChkuoXZ/Ex45P+D+9t2ZQ2JPM3O06DpkFyrSCOe/9s=";
 
