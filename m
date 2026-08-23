From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] sdroxide: work around bug in fetchCargoVendor
Date: Sun, 23 Aug 2026 21:18:43 +0000
Message-ID: <555859.patch.f57561f628e1@nixpkgs.nixlore.dev>
In-Reply-To: <555859@nixpkgs.nixlore.dev>
References: <555859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555859/commits/f57561f628e18fa7efd495493a0de9726702f782
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdroxide/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/sd/sdroxide/package.nix b/pkgs/by-name/sd/sdroxide/package.nix
index 067dc78bb368..5624f6b1768b 100644
--- a/pkgs/by-name/sd/sdroxide/package.nix
+++ b/pkgs/by-name/sd/sdroxide/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchurl,
   rustPlatform,
   pkgconf,
   alsa-lib,
@@ -16,6 +17,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-obVqYyrZRzKpt2/LU0T6XPg8wa6GdegLy3NykAHCHl0=";
   };
 
+  # HACK: the deep_filter crate include_bytes! from its workspace
+  #  (but outside its directory) which fetchCargoVendor cannot handle
+  prePatch = let
+    model = fetchurl {
+      url = "https://github.com/Rikorose/DeepFilterNet/raw/978576aa8400552a4ce9730838c635aa30db5e61/models/DeepFilterNet3_onnx.tar.gz";
+      hash = "sha256-yU2R9wkRAByUbg+rtKqa3DcEX0WgO1YAjLDIJEy2NhY=";
+    };
+  in ''
+    mkdir ../sdroxide-1.5.0-vendor/source-git-0/models
+    ln -s ${model} ../sdroxide-1.5.0-vendor/source-git-0/models/DeepFilterNet3_onnx.tar.gz
+  '';
+
   cargoHash = "sha256-RChkuoXZ/Ex45P+D+9t2ZQ2JPM3O06DpkFyrSCOe/9s=";
 
   __structuredAttrs = true;
