From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vopono: fix build with system aws-lc and zstd
Date: Tue, 10 Nov 2026 20:48:58 +0000
Message-ID: <586386.patch.cd4a7090581f@nixpkgs.nixlore.dev>
In-Reply-To: <586386@nixpkgs.nixlore.dev>
References: <586386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586386/commits/cd4a7090581f2a3fb2805215746dd89827d6f85e
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/vopono/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/vo/vopono/package.nix b/pkgs/by-name/vo/vopono/package.nix
index 02bb0b288a4f..3961641ff9ad 100644
--- a/pkgs/by-name/vo/vopono/package.nix
+++ b/pkgs/by-name/vo/vopono/package.nix
@@ -2,6 +2,9 @@
   lib,
   fetchCrate,
   rustPlatform,
+  pkg-config,
+  aws-lc,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -15,6 +18,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-vCHYYUXLhVZq09GPEBEtyumgJEMPqDTKuv7HIY65ToM=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
+
   meta = {
     description = "Run applications through VPN connections in network namespaces";
     homepage = "https://github.com/jamesmcm/vopono";
