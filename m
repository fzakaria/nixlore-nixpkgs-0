From: "Nivalux" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {wordcraft,deckcraft,gridcraft,vectorcraft,photocraft,filmcraft,lightcraft,pdfcraft,soundcraft}: disable update checks
Date: Sat, 28 Nov 2026 14:26:22 +0000
Message-ID: <594587.patch.5b49f2e1db14@nixpkgs.nixlore.dev>
In-Reply-To: <594587@nixpkgs.nixlore.dev>
References: <594587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594587/commits/5b49f2e1db14bcfe56eae79aafb5a63e5642bced
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (qwen3.8-fn-gufo-mtp)
---
 pkgs/by-name/de/deckcraft/package.nix   | 4 ++++
 pkgs/by-name/fi/filmcraft/package.nix   | 2 ++
 pkgs/by-name/gr/gridcraft/package.nix   | 4 ++++
 pkgs/by-name/li/lightcraft/package.nix  | 3 ++-
 pkgs/by-name/pd/pdfcraft/package.nix    | 2 +-
 pkgs/by-name/ph/photocraft/package.nix  | 4 ++++
 pkgs/by-name/so/soundcraft/package.nix  | 2 ++
 pkgs/by-name/ve/vectorcraft/package.nix | 4 ++++
 pkgs/by-name/wo/wordcraft/package.nix   | 4 ++++
 9 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deckcraft/package.nix b/pkgs/by-name/de/deckcraft/package.nix
index cf3be5044d01..ac075a91dcc9 100644
--- a/pkgs/by-name/de/deckcraft/package.nix
+++ b/pkgs/by-name/de/deckcraft/package.nix
@@ -67,6 +67,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # [[patch.unused]] egui fork entries break cargo --offline.
   postPatch = ''
     sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
+
+    # No upstream opt-out yet: https://github.com/storytold/craft-libs/issues/492
+    substituteInPlace apps/deckcraft/src/main.rs \
+      --replace-fail 'app.enable_update_checks();' '// app.enable_update_checks();'
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/fi/filmcraft/package.nix b/pkgs/by-name/fi/filmcraft/package.nix
index c7198b103aee..e187c60a186b 100644
--- a/pkgs/by-name/fi/filmcraft/package.nix
+++ b/pkgs/by-name/fi/filmcraft/package.nix
@@ -71,6 +71,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Leave egui_extras: it is a real workspace.dependencies entry.
   postPatch = ''
     sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
+
+    # No upstream opt-out yet: https://github.com/storytold/craft-libs/issues/492
     substituteInPlace apps/filmcraft/src/main.rs \
       --replace-fail 'app.set_startup_update_check(true);' 'app.set_startup_update_check(false);'
   '';
diff --git a/pkgs/by-name/gr/gridcraft/package.nix b/pkgs/by-name/gr/gridcraft/package.nix
index 901a7c6b82db..006e699f1ede 100644
--- a/pkgs/by-name/gr/gridcraft/package.nix
+++ b/pkgs/by-name/gr/gridcraft/package.nix
@@ -58,6 +58,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # sandbox ("required built-in appearance SystemAppearance not found").
   postPatch = ''
     sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
+
+    # No upstream opt-out yet: https://github.com/storytold/craft-libs/issues/492
+    substituteInPlace apps/gridcraft/src/main.rs \
+      --replace-fail 'app.start_update_check();' '// app.start_update_check();'
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     rm apps/gridcraft/tests/mac_menu_appkit.rs
diff --git a/pkgs/by-name/li/lightcraft/package.nix b/pkgs/by-name/li/lightcraft/package.nix
index 5f25a7106d57..50a26296c87a 100644
--- a/pkgs/by-name/li/lightcraft/package.nix
+++ b/pkgs/by-name/li/lightcraft/package.nix
@@ -72,9 +72,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   # Unused egui fork patches break cargo --offline.
-  # Until https://github.com/storytold/craft-libs/issues/492: startup update UI does not work on NixOS.
   postPatch = ''
     sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
+
+    # No upstream opt-out yet: https://github.com/storytold/craft-libs/issues/492
     substituteInPlace apps/lightcraft/src/main.rs \
       --replace-fail 'app.set_startup_update_check(true);' 'app.set_startup_update_check(false);'
   '';
diff --git a/pkgs/by-name/pd/pdfcraft/package.nix b/pkgs/by-name/pd/pdfcraft/package.nix
index f5d7316363d2..6f904045d10e 100644
--- a/pkgs/by-name/pd/pdfcraft/package.nix
+++ b/pkgs/by-name/pd/pdfcraft/package.nix
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = ''
     sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
 
-    # Until https://github.com/storytold/craft-libs/issues/492: startup update UI does not work on NixOS.
+    # No upstream opt-out yet: https://github.com/storytold/craft-libs/issues/492
     substituteInPlace apps/pdfcraft/src/main.rs \
       --replace-fail 'app.set_startup_update_check(true);' 'app.set_startup_update_check(false);'
   ''
diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
index f249e6238194..ea3832aed102 100644
--- a/pkgs/by-name/ph/photocraft/package.nix
+++ b/pkgs/by-name/ph/photocraft/package.nix
@@ -81,6 +81,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # [[patch.unused]] egui fork entries in Cargo.toml break cargo --offline in the sandbox.
   postPatch = ''
     sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
+
+    # No upstream opt-out yet: https://github.com/storytold/craft-libs/issues/492
+    substituteInPlace crates/engine/src/prefs.rs \
+      --replace-fail 'automatically_check_updates: true,' 'automatically_check_updates: false,'
   '';
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
diff --git a/pkgs/by-name/so/soundcraft/package.nix b/pkgs/by-name/so/soundcraft/package.nix
index e4509cdf1648..aa1cf0fe0ac5 100644
--- a/pkgs/by-name/so/soundcraft/package.nix
+++ b/pkgs/by-name/so/soundcraft/package.nix
@@ -37,6 +37,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Leave egui_extras: it is a real workspace.dependencies entry.
   postPatch = ''
     sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
+
+    # No upstream opt-out yet: https://github.com/storytold/craft-libs/issues/492
     substituteInPlace apps/soundcraft/src/main.rs \
       --replace-fail 'app.set_startup_update_check(true);' 'app.set_startup_update_check(false);'
   '';
diff --git a/pkgs/by-name/ve/vectorcraft/package.nix b/pkgs/by-name/ve/vectorcraft/package.nix
index fdf07b54a309..af4c8c4a4df0 100644
--- a/pkgs/by-name/ve/vectorcraft/package.nix
+++ b/pkgs/by-name/ve/vectorcraft/package.nix
@@ -71,6 +71,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # [[patch.unused]] egui fork entries in Cargo.toml break cargo --offline in the sandbox.
   postPatch = ''
     sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
+
+    # No upstream opt-out yet: https://github.com/storytold/craft-libs/issues/492
+    substituteInPlace apps/vectorcraft/src/main.rs \
+      --replace-fail 'app.set_startup_update_check(true);' 'app.set_startup_update_check(false);'
   '';
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
diff --git a/pkgs/by-name/wo/wordcraft/package.nix b/pkgs/by-name/wo/wordcraft/package.nix
index 50b9c3c4012a..407d2046a2f5 100644
--- a/pkgs/by-name/wo/wordcraft/package.nix
+++ b/pkgs/by-name/wo/wordcraft/package.nix
@@ -62,6 +62,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postPatch = ''
     sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
+
+    # No upstream opt-out yet: https://github.com/storytold/craft-libs/issues/492
+    substituteInPlace apps/wordcraft/src/main.rs \
+      --replace-fail 'app.set_startup_update_check(true);' 'app.set_startup_update_check(false);'
   '';
 
   cargoBuildFlags = [
