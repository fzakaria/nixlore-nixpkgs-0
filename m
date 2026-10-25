From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arnis: 3.1.0 -> 3.3.0
Date: Sun, 25 Oct 2026 11:43:42 +0000
Message-ID: <578760.patch.810cb5bc7331@nixpkgs.nixlore.dev>
In-Reply-To: <578760@nixpkgs.nixlore.dev>
References: <578760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578760/commits/810cb5bc733106ddb1afd7b823655d5ec850d9e5
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arnis/package.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/arnis/package.nix b/pkgs/by-name/ar/arnis/package.nix
index 3abde9f40c02..07569b5b386c 100644
--- a/pkgs/by-name/ar/arnis/package.nix
+++ b/pkgs/by-name/ar/arnis/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   cargo-tauri,
+  cacert,
   wrapGAppsHook4,
   webkitgtk_4_1,
   pkg-config,
@@ -12,16 +13,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "arnis";
-  version = "3.1.0";
+  version = "3.3.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "louis-e";
     repo = "arnis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BS+kzgVE3DnFrV1V5FQuKG0cytbFhcLZdJbXNPAvcmc=";
+    hash = "sha256-fn2YGDJVb8ICfVOxVCUzPR+T+aYJr83e95O7YXxh+AE=";
   };
 
-  cargoHash = "sha256-h8dy4ZdQFY8tYS9fuV4p6FM0IrFFWgJrhM5Dd8L96Yc=";
+  cargoHash = "sha256-tPOHSiX7md/ga0+0ROB0Ar4/ZRW/Vifl/4XlxULOzbU=";
 
   nativeBuildInputs = [
     cargo-tauri.hook
@@ -36,9 +38,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
+  nativeCheckInputs = [ cacert ];
+
   checkFlags = [
-    # Fail to run in sandbox environment
+    # Fetches OSM data from Overpass, which the build sandbox does not allow
     "--skip=map_transformation::translate::translator::tests::test_translate_by_vector"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    # Passes on x86_64, but overflows the test-thread stack on aarch64
+    "--skip=world_editor::bedrock::leveldb_options_tests::bedrock_db_survives_heavy_compaction"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=mapillary::fetch::tests::the_run_counts_what_it_asked_of_the_network"
   ];
 
   nativeInstallCheckInputs = [
@@ -57,6 +68,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "${placeholder "out"}/${binSubdirectory}/arnis";
   doInstallCheck = true;
 
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
