From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: 3.0.1 -> 3.0.2
Date: Mon, 26 Oct 2026 13:29:12 +0000
Message-ID: <579216.patch.19781084e1ba@nixpkgs.nixlore.dev>
In-Reply-To: <579216@nixpkgs.nixlore.dev>
References: <579216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579216/commits/19781084e1ba6788b79231794e45cc605b402dd2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-vibe/compare/v3.0.1...v3.0.2

Changelog: https://github.com/mistralai/mistral-vibe/blob/v3.0.2/CHANGELOG.md
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 10 ++++++++--
 pkgs/by-name/mi/mistral-vibe/vibe-rs.nix | 11 ++++++++++-
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index e863d7fead4e..e0180f6bf47c 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -24,7 +24,7 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "3.0.1";
+  version = "3.0.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -32,7 +32,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W1gpG0eZYXbY4j3/dtOMpvIznLAmNDYGkXdJJvaA6eA=";
+    hash = "sha256-LY9YJbJO8Id1AFGpJvyDSGB8vJtUPdQteLiYE1IWrwU=";
   };
 
   patches = [
@@ -248,6 +248,12 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     # RuntimeError: Session lease file watcher did not start
     "test_unified_lease_subscription_ends_with_its_connection"
     "test_unified_lease_subscription_reports_held_sessions_then_changes"
+
+    # The skill file watcher never reports changes in the sandbox (TimeoutError)
+    "test_a_configured_skill_path_created_later_is_picked_up"
+    "test_a_new_skill_file_yields_one_change"
+    "test_a_skill_written_after_the_session_opened_is_picked_up_without_reload"
+    "test_a_watch_with_nothing_to_watch_waits_for_a_folder"
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
index 9545f94f8304..39cbdebd6605 100644
--- a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
+++ b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
@@ -6,6 +6,7 @@
   alsa-lib,
   oniguruma,
   cacert,
+  coreutils,
   gitMinimal,
 
   version,
@@ -19,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/vibe/cli-rust";
 
-  cargoHash = "sha256-hOlWJ4cXgUuY9zP6EhBrtV7H+babY8g/Pxmxe893DuY=";
+  cargoHash = "sha256-BlLq0rCFmDTK11f9dam8Fc/kJVNqa82C/L6UKKG0+M0=";
 
   nativeBuildInputs = [
     pkg-config
@@ -38,6 +39,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.RUSTONIG_SYSTEM_LIBONIG = true;
 
+  # Fake clipboard tools in the tests call `/bin/cat`, which is absent from the sandbox
+  postPatch = ''
+    substituteInPlace tests/isolated/clipboard_linux.rs \
+      --replace-fail \
+        "/bin/cat" \
+        "${lib.getExe' coreutils "cat"}"
+  '';
+
   nativeCheckInputs = [
     # reqwest (sentry) fails to build without CA certificates
     cacert
