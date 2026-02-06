From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inlyne: fix "Failed to find an appropriate adapter"
Date: Fri, 06 Feb 2026 17:45:15 +0000
Message-ID: <487708.patch.61c49c50a2d3@nixpkgs.nixlore.dev>
In-Reply-To: <487708@nixpkgs.nixlore.dev>
References: <487708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487708/commits/61c49c50a2d3cf65782bb18a6440cbca82e74d90
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inlyne/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/in/inlyne/package.nix b/pkgs/by-name/in/inlyne/package.nix
index bbfe5db25c18..7dc91920bca6 100644
--- a/pkgs/by-name/in/inlyne/package.nix
+++ b/pkgs/by-name/in/inlyne/package.nix
@@ -16,6 +16,7 @@
   libGL,
   openssl,
   oniguruma,
+  vulkan-loader,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -72,6 +73,7 @@ rustPlatform.buildRustPackage rec {
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf $out/bin/inlyne \
+      --add-needed ${lib.getLib vulkan-loader}/lib/libvulkan.so \
       --add-rpath ${
         lib.makeLibraryPath [
           libGL
