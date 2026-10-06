From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-pup: 1.19.1 -> 1.26.0
Date: Tue, 06 Oct 2026 13:57:32 +0000
Message-ID: <570881.patch.29a8d8a0e0ca@nixpkgs.nixlore.dev>
In-Reply-To: <570881@nixpkgs.nixlore.dev>
References: <570881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570881/commits/29a8d8a0e0cad105f62dc192ded5d43f50954d46
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
index b4eb9a5fcdf3..a7dd8e675b45 100644
--- a/pkgs/by-name/da/datadog-pup/package.nix
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datadog-pup";
-  version = "1.19.1";
+  version = "1.26.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -19,16 +19,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DataDog";
     repo = "pup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iEJ4tycN/WBuFBYe6QRXuNewC4bknfQ4yqt8vlaWu7k=";
+    hash = "sha256-mOfx8FlsjtW90NstauqQEkJ1i+oTOADJ4Ns+8wfsbuI=";
   };
 
-  cargoHash = "sha256-EqoHxnkIq6PE1FoXxN9wrsZKMe4iWB/YPTlSZKo1sf0=";
+  cargoHash = "sha256-Owv80DIRsW4L0rvsy+Qv8PI4SBlk245LUYTLOugixYM=";
 
   checkType = "debug";
   dontUseCargoParallelTests = true;
   __darwinAllowLocalNetworking = true;
 
-  checkFlags = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+  checkFlags = [
+    # These tests fail when stdout is a tty, due to ANSI color codes from comfy-table
+    "--skip=output::tests::test_table_links_cover_scalar_vertical_and_horizontal_layouts"
+    "--skip=output::tests::test_table_links_emit_normalized_targets"
+    "--skip=output::tests::test_table_links_preserve_invisible_separators"
+    "--skip=output::tests::test_table_links_reject_user_info_urls"
+    "--skip=output::tests::test_table_links_use_full_target_for_truncated_labels"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # This test is missing a case for aarch64-linux
     "--skip=extensions::install::tests::test_find_platform_asset_found"
   ];
