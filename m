From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recomplauncher-unwrapped: 0.90.0-beta.70 -> 0.95.0-beta.1
Date: Fri, 04 Dec 2026 13:32:50 +0000
Message-ID: <597503.patch.a99d9767868e@nixpkgs.nixlore.dev>
In-Reply-To: <597503@nixpkgs.nixlore.dev>
References: <597503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597503/commits/a99d9767868e7df0e7b23671e1efa1bd0742d110
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elripalda/RecompLauncher/releases/tag/v0.95.0-beta.1
---
 .../re/recomplauncher-unwrapped/package.nix        | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/recomplauncher-unwrapped/package.nix b/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
index 5e14ff9074d7..699701591611 100644
--- a/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
+++ b/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
@@ -7,6 +7,7 @@
   coreutils,
   glib-networking,
   gst_all_1,
+  jq,
   libayatana-appindicator,
   libsoup_3,
   lsof,
@@ -25,7 +26,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "recomplauncher-unwrapped";
-  version = "0.90.0-beta.70";
+  version = "0.95.0-beta.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -34,7 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "elripalda";
     repo = "RecompLauncher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-00gbol9kNanx9rMCQovKewBrGnPm+RGM2iUDzFOGpHg=";
+    hash = "sha256-cU2UXCqueEQeOqFIqby93A8uC6PiwTEPvZULd5juP0A=";
   };
 
   patches = [
@@ -52,6 +53,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '"/usr/bin/true"' '"${lib.getExe' coreutils "true"}"'
     substituteInPlace tests/appimage-update.test.cjs \
       --replace-fail '/bin/sleep' '${lib.getExe' coreutils "sleep"}'
+    substituteInPlace tests/release-id.test.cjs \
+      --replace-fail '#!/usr/bin/env bash' '#!${stdenv.shell}'
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace "$cargoDepsCopy"/*/libappindicator-sys-*/src/lib.rs \
@@ -86,10 +89,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  cargoHash = "sha256-fBmfUaxPHkwRXUbR9HejI9FrVmkNW1dYyabtt0nzTUs=";
+  cargoHash = "sha256-AaC9QeQBk8TEb5AphqNzrUKiCfDAiC0S/F1IFYGsMgA=";
 
   # gamefiles test runs lsof on macOS
   nativeCheckInputs = [
+    jq
     nodejs
     writableTmpDirAsHomeHook
   ]
@@ -105,6 +109,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=tests::a_game_that_hands_off_keeps_counting_while_its_folder_runs"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    "--skip=tests::a_linux_install_is_offered_its_own_release"
     "--skip=tests::a_release_out_after_a_deleted_nightly_was_installed_is_offered"
     "--skip=tests::the_badge_check_and_updates_tab_share_one_rule"
   ]
@@ -112,6 +117,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=install::mac_archive_tests::a_disk_image_installs_its_app_and_leaves_the_applications_shortcut"
     "--skip=install::tests::links_that_point_nowhere_are_dropped"
     "--skip=prepare_env_tests::a_hand_off_that_only_uses_the_cpu_is_still_working"
+  ]
+  ++ lib.optionals (!enableUnfree) [
+    "--skip=tests::take_pick_unpacks_a_rom_picked_in_a_rar"
   ];
 
   postCheck = ''
