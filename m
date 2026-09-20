From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipaste: 2.4.1 -> 2.5.0
Date: Sun, 20 Sep 2026 09:35:20 +0000
Message-ID: <565183.patch.5086282d00ae@nixpkgs.nixlore.dev>
In-Reply-To: <565183@nixpkgs.nixlore.dev>
References: <565183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565183/commits/5086282d00aea1201fd0300231b35453c9d9b47b
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipaste/package.nix | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clipaste/package.nix b/pkgs/by-name/cl/clipaste/package.nix
index d74ceabc8af1..3d511e35fd62 100644
--- a/pkgs/by-name/cl/clipaste/package.nix
+++ b/pkgs/by-name/cl/clipaste/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clipaste";
-  version = "2.4.1";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "hqhq1025";
     repo = "clipaste";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4I/37f2iEQA9oqEhcXAo4lwZKtZuCt5MaL4v4OYpdc0=";
+    hash = "sha256-tLdtz/zDC3ooh1+8CpVCRc0NqIde08GNf3EMmQFUfCM=";
   };
 
-  cargoHash = "sha256-14EbKpzAUlnP+rzEWk3e8CYkAtw36exDfDFTK1HFsr8=";
+  cargoHash = "sha256-N2QYxyJApXAeBnG1m3kNwm4d8ZOmjjhmOFF+x6E7as4=";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -29,6 +29,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # already cover correctness.
     "--skip"
     "ssh_setup::tests::remote_script_run_installs_into_empty_home"
+
+    # Need the real NSPasteboard, which is unreachable in the sandbox.
+    # The pure-logic tests in the same module still run.
+    "--skip"
+    "macos::tests::browser_image_with_many_representations_is_normalized"
+    "--skip"
+    "macos::tests::concurrent_copy_remains_pending_for_the_next_poll"
+    "--skip"
+    "macos::tests::declared_image_without_data_remains_pending"
+    "--skip"
+    "macos::tests::image_written_after_an_empty_poll_is_not_lost"
+    "--skip"
+    "macos::tests::missing_optional_format_does_not_block_valid_image"
+    "--skip"
+    "macos::tests::normalization_does_not_overwrite_a_newer_copy_during_save"
+    "--skip"
+    "macos::tests::normalization_links_original_copy_and_preserves_representations"
+    "--skip"
+    "macos::tests::private_images_and_multiple_items_are_not_normalized"
+    "--skip"
+    "macos::tests::rapid_distinct_copies_are_processed_and_text_clears_remote_image"
   ];
 
   passthru = {
