From: "scarlet-storm" <12461256+scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins: Fix build for plugins built from nushell src
Date: Thu, 22 Oct 2026 17:26:53 +0000
Message-ID: <577468.patch.4b7dd54a055b@nixpkgs.nixlore.dev>
In-Reply-To: <577468@nixpkgs.nixlore.dev>
References: <577468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577468/commits/4b7dd54a055b723b960717ea6faa99e728005d0c
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since cargoHash is inherited from nushell, but not the cargoPatches it
can result in hash mismatch when fetching cargo-deps.
Also inherit the patches along with src from nushell

(cherry picked from commit ba6cffde365131319124f7c05fe8106b4b5e2644)
---
 pkgs/by-name/nu/nushell-plugin-formats/package.nix | 6 +++---
 pkgs/by-name/nu/nushell-plugin-gstat/package.nix   | 6 +++---
 pkgs/by-name/nu/nushell-plugin-polars/package.nix  | 6 +++---
 pkgs/by-name/nu/nushell-plugin-query/package.nix   | 6 +++---
 4 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/nu/nushell-plugin-formats/package.nix b/pkgs/by-name/nu/nushell-plugin-formats/package.nix
index d008f8e9bb59..c24f41b6b51e 100644
--- a/pkgs/by-name/nu/nushell-plugin-formats/package.nix
+++ b/pkgs/by-name/nu/nushell-plugin-formats/package.nix
@@ -20,13 +20,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     extraArgs = [ "--version=skip" ];
   };
 
+  patches = nushell.patches or [ ];
+
   meta = {
     description = "Formats plugin for Nushell";
     mainProgram = "nu_plugin_formats";
     homepage = "https://github.com/nushell/nushell/tree/${finalAttrs.version}/crates/nu_plugin_formats";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      viraptor
-    ];
+    maintainers = with lib.maintainers; [ viraptor ];
   };
 })
diff --git a/pkgs/by-name/nu/nushell-plugin-gstat/package.nix b/pkgs/by-name/nu/nushell-plugin-gstat/package.nix
index 761c6d1c1fb2..36aa2cbdc802 100644
--- a/pkgs/by-name/nu/nushell-plugin-gstat/package.nix
+++ b/pkgs/by-name/nu/nushell-plugin-gstat/package.nix
@@ -22,13 +22,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     extraArgs = [ "--version=skip" ];
   };
 
+  patches = nushell.patches or [ ];
+
   meta = {
     description = "Git status plugin for Nushell";
     mainProgram = "nu_plugin_gstat";
     homepage = "https://github.com/nushell/nushell/tree/${finalAttrs.version}/crates/nu_plugin_gstat";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      mrkkrp
-    ];
+    maintainers = with lib.maintainers; [ mrkkrp ];
   };
 })
diff --git a/pkgs/by-name/nu/nushell-plugin-polars/package.nix b/pkgs/by-name/nu/nushell-plugin-polars/package.nix
index bfd1aeba1821..44af75beab61 100644
--- a/pkgs/by-name/nu/nushell-plugin-polars/package.nix
+++ b/pkgs/by-name/nu/nushell-plugin-polars/package.nix
@@ -17,9 +17,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildAndTestSubdir = "crates/nu_plugin_polars";
 
-  checkFlags = [
-    "--skip=dataframe::command::core::to_repr::test::test_examples"
-  ];
+  checkFlags = [ "--skip=dataframe::command::core::to_repr::test::test_examples" ];
+
+  patches = nushell.patches or [ ];
 
   passthru.updateScript = nix-update-script {
     # Skip the version check and only check the hash because we inherit version from nushell.
diff --git a/pkgs/by-name/nu/nushell-plugin-query/package.nix b/pkgs/by-name/nu/nushell-plugin-query/package.nix
index d9362abb8583..332ec7b05c33 100644
--- a/pkgs/by-name/nu/nushell-plugin-query/package.nix
+++ b/pkgs/by-name/nu/nushell-plugin-query/package.nix
@@ -21,6 +21,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildAndTestSubdir = "crates/nu_plugin_query";
 
+  patches = nushell.patches or [ ];
+
   passthru.updateScript = nix-update-script {
     # Skip the version check and only check the hash because we inherit version from nushell.
     extraArgs = [ "--version=skip" ];
@@ -31,8 +33,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "nu_plugin_query";
     homepage = "https://github.com/nushell/nushell/tree/${finalAttrs.version}/crates/nu_plugin_query";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      happysalada
-    ];
+    maintainers = with lib.maintainers; [ happysalada ];
   };
 })
