From: "ilkecan" <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bign-handheld-thumbnailer: build with meson
Date: Wed, 14 Jan 2026 21:13:20 +0000
Message-ID: <480164.patch.adf23eb13e95@nixpkgs.nixlore.dev>
In-Reply-To: <480164@nixpkgs.nixlore.dev>
References: <480164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480164/commits/adf23eb13e95953c4e240362d5e057756724fd05
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bi/bign-handheld-thumbnailer/package.nix  | 25 ++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix b/pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix
index 5485302c5b60..40503484be57 100644
--- a/pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix
+++ b/pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix
@@ -1,15 +1,20 @@
 {
   lib,
   bign-handheld-thumbnailer,
+  cargo,
   fetchFromGitHub,
   glib,
+  meson,
+  ninja,
   nix-update-script,
   pkg-config,
   rustPlatform,
+  rustc,
+  stdenv,
   testers,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bign-handheld-thumbnailer";
   version = "1.2.0";
 
@@ -20,14 +25,28 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-+iWf5ybCUHlZz3Ybw3bwLKzlsmiVwep2alVDvL9bG2A=";
   };
 
-  cargoHash = "sha256-vfTbfg1CAbc//UZtI5trw6znqnNGy6AiCSQNE68vch8=";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-vfTbfg1CAbc//UZtI5trw6znqnNGy6AiCSQNE68vch8=";
+  };
 
   strictDeps = true;
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    cargo
+    meson
+    ninja
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustc
+  ];
 
   buildInputs = [ glib ];
 
+  mesonFlags = [
+    "-Dupdate_mime_database=false"
+  ];
+
   passthru = {
     tests.version = testers.testVersion {
       package = bign-handheld-thumbnailer;
