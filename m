From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] tokscale: fix build with system zstd
Date: Fri, 13 Nov 2026 14:39:15 +0000
Message-ID: <587711.patch.88266aa516e7@nixpkgs.nixlore.dev>
In-Reply-To: <587711@nixpkgs.nixlore.dev>
References: <587711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587711/commits/88266aa516e7dc5331122a4e3b4944d1a1c91c4c
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: zstd-sys needs a system libzstd since #537108 made cargoSetupHook force system libraries, and the package did not provide one.

Fix: add zstd to buildInputs. Skip five timezone tests that cannot run in the sandbox: chrono 0.4.43 reads zoneinfo only from the hardcoded /usr/share/zoneinfo (ignores TZDIR), which does not exist there, so the tests' auto-pinning of the bucket timezone finds no zone.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/to/tokscale/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/to/tokscale/package.nix b/pkgs/by-name/to/tokscale/package.nix
index c5176c29ac3e..ac827abf5b7d 100644
--- a/pkgs/by-name/to/tokscale/package.nix
+++ b/pkgs/by-name/to/tokscale/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   openssl,
   sqlite,
+  zstd,
   nix-update-script,
   versionCheckHook,
 }:
@@ -31,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     openssl
     sqlite
+    zstd
   ];
 
   env = {
@@ -43,6 +45,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=test_pricing_command_json"
     "--skip=test_pricing_command_success"
     "--skip=test_pricing_command_with_provider"
+
+    # chrono reads /usr/share/zoneinfo (ignores TZDIR), which the sandbox lacks
+    "--skip=test_auto_pinning_never_overwrites_a_settings_file_it_could_not_read"
+    "--skip=test_auto_pinning_recovers_from_a_bucket_timezone_that_names_no_zone"
+    "--skip=test_first_run_pins_the_host_timezone_without_changing_its_own_output"
+    "--skip=test_submit_dry_run_preserves_local_date_ahead_of_utc"
+    "--skip=test_unpinned_first_scan_still_buckets_by_the_host_timezone"
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
