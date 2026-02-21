From: "Mateusz Wykurz" <wykurz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcp: 0.21.1 -> 0.31.0
Date: Sat, 21 Feb 2026 04:47:47 +0000
Message-ID: <492667.patch.9a2e28f58b93@nixpkgs.nixlore.dev>
In-Reply-To: <492667@nixpkgs.nixlore.dev>
References: <492667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492667/commits/9a2e28f58b937b0d78ec877f67d33ed231cd7556
X-GitHub-Login: wykurz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rcp/package.nix | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
index 9441b2db1db7..bc337dce02df 100644
--- a/pkgs/by-name/rc/rcp/package.nix
+++ b/pkgs/by-name/rc/rcp/package.nix
@@ -1,22 +1,21 @@
 {
   lib,
-  stdenv,
+  pkgsStatic,
   fetchFromGitHub,
-  rustPlatform,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+pkgsStatic.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rcp";
-  version = "0.21.1";
+  version = "0.31.0";
 
   src = fetchFromGitHub {
     owner = "wykurz";
     repo = "rcp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ayT8lp8XqkvtUaff2Iy+5IVyJ/ukKl0qruEWjBlgAvo=";
+    hash = "sha256-ghFVGbud3aKJPvjNchsgPUSioNAxg4TJlUIYMp9+cJo=";
   };
 
-  cargoHash = "sha256-AcH5V5hapVQgGrwWAEN6Xpj00RRNqZiCSn+/onpmd50=";
+  cargoHash = "sha256-eyIO8lxmGdZKEDW+GSVARm5u3X0vx1RJLG8Ljbk0Zb8=";
 
   env.RUSTFLAGS = "--cfg tokio_unstable";
 
@@ -25,8 +24,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=copy::copy_tests::check_default_mode"
     "--skip=test_weird_permissions"
     "--skip=test_edge_case_special_permissions"
+    "--skip=test_default_strips_special_bits_on_directories"
+    "--skip=test_default_strips_special_bits_on_files"
+    "--skip=test_default_preserves_special_bits_on_directories"
+    "--skip=test_preserve_all_preserves_special_bits_on_directories"
+    "--skip=test_preserve_all_preserves_special_bits_on_files"
+    "--skip=test_preserve_settings_dir_gid_time_7777"
+    "--skip=test_preserve_settings_dir_7777_preserves_special_bits"
+    "--skip=test_preserve_settings_file_7777_preserves_special_bits"
+    "--skip=test_preserve_settings_none_strips_special_bits_on_directories"
+    # this test expects overwrite behavior that doesn't work in a sandbox
+    "--skip=test_overwrite_behavior"
     # these tests require network access to determine local IP address
     "--skip=test_remote"
+    # these tests expect to find version/git info from Cargo.toml, which isn't available in the sandbox
+    "--skip=version::tests::test_current_version"
+    "--skip=test_protocol_version_has_git_info"
+    "--skip=test_rcpd_protocol_version_has_git_info"
   ];
 
   meta = {
@@ -36,8 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = with lib.licenses; [ mit ];
     mainProgram = "rcp";
     maintainers = with lib.maintainers; [ wykurz ];
-    # Building procfs on an for a unsupported platform. Currently only linux and android are supported
-    # (Your current target_os is macos)
-    broken = stdenv.hostPlatform.isDarwin;
+    # procfs only supports Linux and Android
+    broken = pkgsStatic.stdenv.hostPlatform.isDarwin;
   };
 })
