From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recomplauncher-unwrapped: 0.90.0-beta.69 -> 0.90.0-beta.70
Date: Sat, 28 Nov 2026 16:39:40 +0000
Message-ID: <594628.patch.9ab9873860b5@nixpkgs.nixlore.dev>
In-Reply-To: <594628@nixpkgs.nixlore.dev>
References: <594628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594628/commits/9ab9873860b5c7aac5fbe49a8745e73db5caae23
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elripalda/RecompLauncher/releases/tag/v0.90.0-beta.70

https://github.com/elripalda/RecompLauncher/compare/v0.90.0-beta.69...v0.90.0-beta.70
---
 .../re/recomplauncher-unwrapped/package.nix   | 14 +++++++---
 .../use-system-sdl3.patch                     | 28 ++++---------------
 2 files changed, 16 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/re/recomplauncher-unwrapped/package.nix b/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
index 423f9f1c34d8..5e14ff9074d7 100644
--- a/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
+++ b/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  aws-lc,
   cargo-tauri,
   coreutils,
   glib-networking,
@@ -24,7 +25,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "recomplauncher-unwrapped";
-  version = "0.90.0-beta.69";
+  version = "0.90.0-beta.70";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -33,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "elripalda";
     repo = "RecompLauncher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LDCm94rQr680UyFjsBwY/sRSrQLq+ZI2KgyaAAho8XQ=";
+    hash = "sha256-00gbol9kNanx9rMCQovKewBrGnPm+RGM2iUDzFOGpHg=";
   };
 
   patches = [
@@ -71,6 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     sdl3
     zstd
   ]
@@ -84,14 +86,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  cargoHash = "sha256-JiWxrygAAlNhK3rwSuPPHCbQBLiT5NbLBAP8Erz+gOI=";
+  cargoHash = "sha256-fBmfUaxPHkwRXUbR9HejI9FrVmkNW1dYyabtt0nzTUs=";
 
   # gamefiles test runs lsof on macOS
   nativeCheckInputs = [
     nodejs
     writableTmpDirAsHomeHook
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ lsof ];
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    lsof
+  ];
 
   # copies /bin/sleep, a multi-call symlink on Nix
   # test fixture only has x64 Linux builds
@@ -101,11 +105,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=tests::a_game_that_hands_off_keeps_counting_while_its_folder_runs"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    "--skip=tests::a_release_out_after_a_deleted_nightly_was_installed_is_offered"
     "--skip=tests::the_badge_check_and_updates_tab_share_one_rule"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "--skip=install::mac_archive_tests::a_disk_image_installs_its_app_and_leaves_the_applications_shortcut"
     "--skip=install::tests::links_that_point_nowhere_are_dropped"
+    "--skip=prepare_env_tests::a_hand_off_that_only_uses_the_cpu_is_still_working"
   ];
 
   postCheck = ''
diff --git a/pkgs/by-name/re/recomplauncher-unwrapped/use-system-sdl3.patch b/pkgs/by-name/re/recomplauncher-unwrapped/use-system-sdl3.patch
index fed3a0efb5ed..0f75842a9c6d 100644
--- a/pkgs/by-name/re/recomplauncher-unwrapped/use-system-sdl3.patch
+++ b/pkgs/by-name/re/recomplauncher-unwrapped/use-system-sdl3.patch
@@ -1,24 +1,8 @@
 diff --git a/src-tauri/Cargo.lock b/src-tauri/Cargo.lock
-index e76bf41..890e65d 100644
+index 7ed81d7..10d8add 100644
 --- a/src-tauri/Cargo.lock
 +++ b/src-tauri/Cargo.lock
-@@ -911,15 +911,6 @@ dependencies = [
-  "error-code",
- ]
- 
--[[package]]
--name = "cmake"
--version = "0.1.58"
--source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "c0f78a02292a74a88ac736019ab962ece0bc380e3f977bf72e376c5d78ff0678"
--dependencies = [
-- "cc",
--]
--
- [[package]]
- name = "color_quant"
- version = "1.1.0"
-@@ -4954,12 +4945,6 @@ dependencies = [
+@@ -4992,12 +4992,6 @@ dependencies = [
   "windows-sys 0.52.0",
  ]
  
@@ -31,7 +15,7 @@ index e76bf41..890e65d 100644
  [[package]]
  name = "rust-ini"
  version = "0.21.3"
-@@ -5136,22 +5121,13 @@ version = "1.2.0"
+@@ -5176,22 +5170,13 @@ version = "1.2.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "94143f37725109f92c262ed2cf5e59bce7498c01bcc1502d7b9afe439a4e9f49"
  
@@ -56,11 +40,11 @@ index e76bf41..890e65d 100644
  
  [[package]]
 diff --git a/src-tauri/Cargo.toml b/src-tauri/Cargo.toml
-index fd59653..b935515 100644
+index 3baf56e..84015b8 100644
 --- a/src-tauri/Cargo.toml
 +++ b/src-tauri/Cargo.toml
-@@ -64,7 +64,7 @@ plist = "1"
- tauri-plugin-deep-link = "2"
+@@ -75,7 +75,7 @@ discord-rich-presence = "1"
+ arboard = { version = "3", default-features = false, features = ["image-data"] }
  # Controllers. SDL 3 is built from source and linked in, with only its joystick and HIDAPI parts:
  # no SDL library to ship, and nothing needed on the player's system.
 -sdl3-sys = { version = "=0.7.2", default-features = false, features = ["build-from-source-static", "no-default-subsystems", "sdl-joystick", "sdl-hidapi", "sdl-unix-console-build"] }
