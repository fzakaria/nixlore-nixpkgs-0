From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pdfcraft: 0.21.1 -> 0.23.0
Date: Mon, 30 Nov 2026 15:25:54 +0000
Message-ID: <595614.patch.fb10fda1e253@nixpkgs.nixlore.dev>
In-Reply-To: <595614@nixpkgs.nixlore.dev>
References: <595614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595614/commits/fb10fda1e25331d87a197299a52f5ef495044838
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/storytold/pdfcraft/compare/v0.21.1...v0.23.0

Changelog: https://github.com/storytold/pdfcraft/releases/tag/v0.23.0
---
 pkgs/by-name/pd/pdfcraft/package.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pd/pdfcraft/package.nix b/pkgs/by-name/pd/pdfcraft/package.nix
index f5d7316363d2..f1cdad280a03 100644
--- a/pkgs/by-name/pd/pdfcraft/package.nix
+++ b/pkgs/by-name/pd/pdfcraft/package.nix
@@ -5,7 +5,7 @@
   versionCheckHook,
   fetchFromGitHub,
   pkg-config,
-  aws-lc,
+  cmake,
   vulkan-loader,
   libxkbcommon,
   libx11,
@@ -35,24 +35,24 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pdfcraft";
-  version = "0.21.1";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "storytold";
     repo = "pdfcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2X2ixtr7mxHRpfhcGghKUO7ib0SFBruBmQPIlTFZ8Ds=";
+    hash = "sha256-C94VWIgdomQXq5kUxhBwd2l+DFKcMWZeqm2+41RtAVo=";
   };
 
-  cargoHash = "sha256-sjnRF9WVDRPrgEgwZEyVIEk3qq3Erkv9cBtlkgb52lc=";
+  cargoHash = "sha256-dnMmJ9VHPpo2nGcmTacZwOfsRFfqygum9Zi3B0+J8vY=";
 
-  # [[patch.unused]] egui fork entries in Cargo.toml break cargo --offline in the sandbox.
+  # [[patch.unused]] entries in Cargo.toml (egui forks, krilla) break cargo --offline in the sandbox.
   postPatch = ''
-    sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
+    sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider|krilla) = /d' Cargo.toml
 
     # Until https://github.com/storytold/craft-libs/issues/492: startup update UI does not work on NixOS.
     substituteInPlace apps/pdfcraft/src/main.rs \
-      --replace-fail 'app.set_startup_update_check(true);' 'app.set_startup_update_check(false);'
+      --replace-fail 'app.set_startup_update_check(!is_nightly());' 'app.set_startup_update_check(false);'
   ''
   + lib.optionalString stdenv.hostPlatform.isx86_64 ''
         # rten-gemm uses AVX512-VNNI intrinsics that fail to compile with nixpkgs rustc.
@@ -79,11 +79,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    cmake
   ];
 
-  # aws-lc-sys >= 0.42 is forced onto the system library by the nixpkgs crate
-  # override (AWS_LC_SYS_USE_SYSTEM=1) and does not find it unless it is here.
-  buildInputs = [ aws-lc ];
+  # Use bundled AWS-LC: BORINGSSL_NO_STATIC_INITIALIZER lets the app handle
+  # OPENSSL_ia32cap itself; the system library aborts before main.
+  # https://github.com/storytold/pdfcraft/issues/2916
+  preBuild = ''
+    unset AWS_LC_SYS_USE_SYSTEM
+  '';
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm644 packaging/linux/ai.storyteller.pdfcraft.desktop \
