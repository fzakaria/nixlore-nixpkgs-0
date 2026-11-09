From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voxtype: fix build with system libraries
Date: Mon, 09 Nov 2026 12:46:52 +0000
Message-ID: <585434.patch.6abc6ca74f0b@nixpkgs.nixlore.dev>
In-Reply-To: <585434@nixpkgs.nixlore.dev>
References: <585434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585434/commits/6abc6ca74f0b6467a33cfc87a2c70a8c071cc16c
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voxtype/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
index eb062659facc..5d75ba5065d1 100644
--- a/pkgs/by-name/vo/voxtype/package.nix
+++ b/pkgs/by-name/vo/voxtype/package.nix
@@ -20,6 +20,7 @@
   openssl,
   pciutils,
   pulseaudio,
+  sqlite,
   wl-clipboard,
   wtype,
   which,
@@ -35,6 +36,7 @@
   vulkan-loader,
 
   onnxSupport ? false,
+  oniguruma,
   onnxruntime,
 
   hipSupport ? false,
@@ -109,6 +111,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     alsa-lib
     openssl
+    sqlite
   ]
   ++ lib.optionals hipSupport (
     with rocmPackages;
@@ -123,6 +126,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     vulkan-loader
   ]
   ++ lib.optionals onnxSupport [
+    oniguruma
     onnxruntime
   ];
 
