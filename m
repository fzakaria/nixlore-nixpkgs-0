From: "Antonis Kotronakis" <mail@akotro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spacetimedb: allow local networking + configd for darwin tests
Date: Sun, 15 Nov 2026 14:19:18 +0000
Message-ID: <588610.patch.e8402944d8b6@nixpkgs.nixlore.dev>
In-Reply-To: <588610@nixpkgs.nixlore.dev>
References: <588610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588610/commits/e8402944d8b6c4521392fd48dbff45cf9ce3c094
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spacetimedb/package.nix | 25 +++++++------------------
 1 file changed, 7 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
index 07b8c81d47ab..7644fa986780 100644
--- a/pkgs/by-name/sp/spacetimedb/package.nix
+++ b/pkgs/by-name/sp/spacetimedb/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   callPackage,
   fetchFromGitHub,
   rustPlatform,
@@ -58,29 +57,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
+  __darwinAllowLocalNetworking = true;
+
   checkFlags = [
     # require wasm32-unknown-unknown target
     "--skip=codegen"
     "--skip=publish"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # flakes on darwin in nix build sandbox, timing out waiting for listen addr
-    "--skip=cli_can_ping_spacetimedb_on_disk"
-    "--skip=cli_can_publish_spacetimedb_on_disk"
-    "--skip=cli_can_publish_no_conflict_does_not_delete_data"
-    "--skip=cli_can_publish_no_conflict_with_delete_data_flag"
-    "--skip=cli_can_publish_no_conflict_without_delete_data_flag"
-    "--skip=cli_can_publish_with_automigration_change"
-    "--skip=cli_cannot_publish_automigration_change_without_yes_break_clients"
-    "--skip=cli_can_publish_automigration_change_with_on_conflict_and_yes_break_clients"
-    "--skip=cli_cannot_publish_automigration_change_with_on_conflict_without_yes_break_clients"
-    "--skip=cli_can_publish_automigration_change_with_delete_data_always_without_yes_break_clients"
-    "--skip=cli_can_publish_automigration_change_with_delete_data_always_and_yes_break_clients"
-    "--skip=cli_cannot_publish_breaking_change_without_flag"
-    "--skip=cli_can_publish_breaking_change_with_delete_data_flag"
-    "--skip=cli_can_publish_breaking_change_with_on_conflict_flag"
   ];
 
+  # system-configuration needs configd: "Attempted to create a NULL object."
+  sandboxProfile = ''
+    (allow mach-lookup (global-name "com.apple.SystemConfiguration.configd"))
+  '';
+
   doInstallCheck = true;
 
   env = {
