From: "Mateusz Wykurz" <wykurz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcp: 0.35.0 -> 0.36.0
Date: Sat, 11 Jul 2026 05:02:30 +0000
Message-ID: <540625.patch.017204290ced@nixpkgs.nixlore.dev>
In-Reply-To: <540625@nixpkgs.nixlore.dev>
References: <540625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540625/commits/017204290ced2dec5bb0bf91bf4dcc8946f24224
X-GitHub-Login: wykurz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rcp/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
index 70797b79a54c..88e66d9926d2 100644
--- a/pkgs/by-name/rc/rcp/package.nix
+++ b/pkgs/by-name/rc/rcp/package.nix
@@ -6,16 +6,16 @@
 
 pkgsStatic.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rcp";
-  version = "0.35.0";
+  version = "0.36.0";
 
   src = fetchFromGitHub {
     owner = "wykurz";
     repo = "rcp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-toO+gVPHfc/drP9Xj0vJOJvOxsH/0VqXKSwfYvkZfnE=";
+    hash = "sha256-laGQWJbke+q0dAdqR8opXw4oQm6wdJJT0/t/A9c7d9s=";
   };
 
-  cargoHash = "sha256-lbS67Hiv0ay0DzzoZsFRxc9EKl9sw+pYJwn9FmXquos=";
+  cargoHash = "sha256-+T9aGsewRHdmKMtZisXv4st+9kBTNtEZnPraLz8S4e8=";
 
   env.RUSTFLAGS = "--cfg tokio_unstable";
 
@@ -33,6 +33,11 @@ pkgsStatic.rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=test_preserve_settings_dir_7777_preserves_special_bits"
     "--skip=test_preserve_settings_file_7777_preserves_special_bits"
     "--skip=test_preserve_settings_none_strips_special_bits_on_directories"
+    "--skip=no_setid_clears_bits_for_unchanged_owner_rule"
+    "--skip=no_setid_clears_existing_bits_for_unrelated_mode"
+    "--skip=no_setid_dry_run_reports_but_does_not_clear_bits"
+    "--skip=no_setid_respects_filter_and_per_type_scope"
+    "--skip=no_setid_retains_sticky_and_clears_setgid_on_directory"
     # this test expects overwrite behavior that doesn't work in a sandbox
     "--skip=test_overwrite_behavior"
     # these tests require network access to determine local IP address
