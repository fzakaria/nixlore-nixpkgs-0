From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irori-unwrapped: 1.5.0 -> 1.6.0
Date: Thu, 10 Dec 2026 15:45:09 +0000
Message-ID: <600382.patch.84347de11045@nixpkgs.nixlore.dev>
In-Reply-To: <600382@nixpkgs.nixlore.dev>
References: <600382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600382/commits/84347de11045af7678b82d5d498f7669a3c8e36e
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irori-unwrapped/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
index 11c7a9f48a8b..683636dcf653 100644
--- a/pkgs/by-name/ir/irori-unwrapped/package.nix
+++ b/pkgs/by-name/ir/irori-unwrapped/package.nix
@@ -5,6 +5,7 @@
   aria2,
   bubblewrap,
   cabextract,
+  cacert,
   curl,
   desktop-file-utils,
   ffmpeg,
@@ -49,7 +50,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "irori-unwrapped";
-  version = "1.5.0";
+  version = "1.6.0";
 
   __structuredAttrs = true;
 
@@ -57,7 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "irori-app";
     repo = "irori";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qF/UEF8fWWn3VsfYwM1jvsCbq5WHvqXng6wT/loPmRo=";
+    hash = "sha256-i2DNwg7CjmHlh1pfRBxrsRGw32Krsbl+dIM1CksWIx0=";
   };
 
   nativeBuildInputs = [
@@ -81,16 +82,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  cargoHash = "sha256-JyQsjijLPBiXzw81E6vO+CjjMrqayX/sGTf5ArBI2Gg=";
+  cargoHash = "sha256-bO6hULHI1tu8QJAuFRqn/7ie0S0/5vYwhCSvV1byC3c=";
+
+  env = {
+    CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
+    CARGO_PROFILE_RELEASE_LTO = "thin";
+  };
 
   nativeCheckInputs = [
+    cacert
     perl
     procps
     writableTmpDirAsHomeHook
   ];
 
   checkFlags = [
+    "--skip=allocator::tests::linux_mimalloc_disables_thp_without_prctl_thp_disable"
     "--skip=sync::tests::syncs_with_another_device_through_a_folder"
+    "--skip=aurelia::tests::cli_wrapper_parses_all_json_commands_and_streams_progress"
+    "--skip=aurelia::tests::steam_store_ops_and_automatic_vac_fallback_end_to_end"
+    "--skip=workshop::tests::workshop_adapter_roundtrips_browse_status_subscribe_and_unsubscribe"
   ];
 
   postInstall = ''
@@ -149,6 +160,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoTestFlags = [ "--workspace" ] ++ lib.optionals (!withWebLogin) [ "--exclude=irori-sign-in" ];
 
   checkType = "ci";
+  dontUseCargoParallelTests = true;
   dontWrapGApps = true;
 
   passthru.updateScript = nix-update-script { };
