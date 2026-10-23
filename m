From: "scarlet-storm" <12461256+scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins: Fix cargoHash mismatch
Date: Fri, 23 Oct 2026 18:48:35 +0000
Message-ID: <577982.patch.3c2f9c7dfa32@nixpkgs.nixlore.dev>
In-Reply-To: <577982@nixpkgs.nixlore.dev>
References: <577982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577982/commits/3c2f9c7dfa320137cc2f4142478393dc1d8b0076
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patches is not applied during cargo deps fetch, so inherit cargoPatches
from nushell which is applied both during vendor fetch & build
fixup f3af85907833d923380e988e9f5cc0ebcd43a875
---
 pkgs/by-name/nu/nushell/plugins/formats/package.nix | 9 +++++++--
 pkgs/by-name/nu/nushell/plugins/gstat/package.nix   | 9 ++++++---
 pkgs/by-name/nu/nushell/plugins/polars/package.nix  | 9 +++++++--
 pkgs/by-name/nu/nushell/plugins/query/package.nix   | 9 ++++++---
 4 files changed, 26 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/formats/package.nix b/pkgs/by-name/nu/nushell/plugins/formats/package.nix
index 56e11744aec8..6c94fb13c5f3 100644
--- a/pkgs/by-name/nu/nushell/plugins/formats/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/formats/package.nix
@@ -9,7 +9,12 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_formats";
-  inherit (nushell) version src cargoHash;
+  inherit (nushell)
+    version
+    src
+    cargoPatches
+    cargoHash
+    ;
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
 
@@ -20,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     extraArgs = [ "--version=skip" ];
   };
 
-  patches = nushell.patches or [ ] ++ [ ../plugin-engine-default-features.patch ];
+  patches = [ ../plugin-engine-default-features.patch ];
 
   meta = {
     description = "Formats plugin for Nushell";
diff --git a/pkgs/by-name/nu/nushell/plugins/gstat/package.nix b/pkgs/by-name/nu/nushell/plugins/gstat/package.nix
index 36aa2cbdc802..150a0baaa849 100644
--- a/pkgs/by-name/nu/nushell/plugins/gstat/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/gstat/package.nix
@@ -10,7 +10,12 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_gstat";
-  inherit (nushell) version src cargoHash;
+  inherit (nushell)
+    version
+    src
+    cargoPatches
+    cargoHash
+    ;
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
   buildInputs = [ openssl ];
@@ -22,8 +27,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     extraArgs = [ "--version=skip" ];
   };
 
-  patches = nushell.patches or [ ];
-
   meta = {
     description = "Git status plugin for Nushell";
     mainProgram = "nu_plugin_gstat";
diff --git a/pkgs/by-name/nu/nushell/plugins/polars/package.nix b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
index 4c8df80e88ae..316db038fd16 100644
--- a/pkgs/by-name/nu/nushell/plugins/polars/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
@@ -10,7 +10,12 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_polars";
-  inherit (nushell) version src cargoHash;
+  inherit (nushell)
+    version
+    src
+    cargoPatches
+    cargoHash
+    ;
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
   buildInputs = [ openssl ];
@@ -19,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   checkFlags = [ "--skip=dataframe::command::core::to_repr::test::test_examples" ];
 
-  patches = nushell.patches or [ ] ++ [ ../plugin-engine-default-features.patch ];
+  patches = [ ../plugin-engine-default-features.patch ];
 
   passthru.updateScript = nix-update-script {
     # Skip the version check and only check the hash because we inherit version from nushell.
diff --git a/pkgs/by-name/nu/nushell/plugins/query/package.nix b/pkgs/by-name/nu/nushell/plugins/query/package.nix
index 332ec7b05c33..7a9fe0d277f0 100644
--- a/pkgs/by-name/nu/nushell/plugins/query/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/query/package.nix
@@ -11,7 +11,12 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_query";
-  inherit (nushell) version src cargoHash;
+  inherit (nushell)
+    version
+    src
+    cargoPatches
+    cargoHash
+    ;
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
   buildInputs = [
@@ -21,8 +26,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildAndTestSubdir = "crates/nu_plugin_query";
 
-  patches = nushell.patches or [ ];
-
   passthru.updateScript = nix-update-script {
     # Skip the version check and only check the hash because we inherit version from nushell.
     extraArgs = [ "--version=skip" ];
