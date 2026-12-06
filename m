From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] disktree: 0.11.0 -> 1.5.0
Date: Sun, 06 Dec 2026 01:24:43 +0000
Message-ID: <598159.patch.81b093a781d1@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/81b093a781d15048495d8c08892fe87957a672eb
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Hydrogen)
(cherry picked from commit 07ead5db9d5dc084a0ed0a28b4b591720a0913f4)
---
 pkgs/by-name/di/disktree/package.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/di/disktree/package.nix b/pkgs/by-name/di/disktree/package.nix
index 67c0fe61c222..52298c124d2d 100644
--- a/pkgs/by-name/di/disktree/package.nix
+++ b/pkgs/by-name/di/disktree/package.nix
@@ -5,6 +5,8 @@
   pkg-config,
   desktop-file-utils,
   makeBinaryWrapper,
+  writableTmpDirAsHomeHook,
+  util-linux,
   fontconfig,
   freetype,
   libGL,
@@ -18,7 +20,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "disktree";
-  version = "0.11.0";
+  version = "1.5.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -27,15 +29,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tobi";
     repo = "disktree";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b7VP3VgOS+zUTR2bhOh6JNcN5mIIeHL/fe3u/eHC+X4=";
+    hash = "sha256-9nwtw2Nho8PbSnClO/FHfRk1KrZq9NWU31pOVBefzxE=";
   };
 
-  cargoHash = "sha256-k+iLvOS+6o5oC+JcG9BJ3UUAzZAQpcpNelKCXsDx0Fw=";
+  cargoHash = "sha256-DtF6JpdkwyqvsnC8WDapMjzRYKlKixr89SFhchnNKe0=";
 
   nativeBuildInputs = [
     pkg-config
     desktop-file-utils
     makeBinaryWrapper
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
@@ -50,7 +53,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   cargoBuildFlags = [ "--package=disktree-app" ];
-  cargoTestFlags = [ "--package=disktree-core" ];
+  # `disktree-core` tests call `rustix::process::geteuid`, whose `process`
+  # feature is enabled through workspace feature unification with `disktree-app`.
+  cargoTestFlags = [
+    "--package=disktree-app"
+    "--package=disktree-core"
+  ];
+  checkFlags = [
+    # `finish_scan` asserts `is_indexing` is still true, which races when the
+    # background scan finishes before the test polls it.
+    "--skip=tests::enter_in_the_focused_volume_picker_scans_the_selected_root"
+  ];
+  nativeCheckInputs = [ util-linux ];
 
   postInstall = ''
     install -Dm644 assets/disktree.svg \
