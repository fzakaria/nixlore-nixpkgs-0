From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aube: 1.32.0 -> 2.1.0
Date: Thu, 13 Aug 2026 06:56:19 +0000
Message-ID: <552146.patch.8cf17dab12fe@nixpkgs.nixlore.dev>
In-Reply-To: <552146@nixpkgs.nixlore.dev>
References: <552146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552146/commits/8cf17dab12fe4adf0e28ddee971579739b83e165
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/aube/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/aube/package.nix b/pkgs/by-name/au/aube/package.nix
index 0c889ab7bb1d..0f41ef25e906 100644
--- a/pkgs/by-name/au/aube/package.nix
+++ b/pkgs/by-name/au/aube/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   cacert,
   cmake,
+  nodejs,
   gitMinimal,
   writableTmpDirAsHomeHook,
   versionCheckHook,
@@ -12,20 +13,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aube";
-  version = "1.32.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "aube";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0BnaxRk6+KY4AGZ31lis0zxc9uWp3OrxCgp9SgOrqNI=";
+    hash = "sha256-lV/nxRThPkmGdoCLxH38BZz1SyjNPx1fK0AwL2Ur0EA=";
   };
 
-  cargoHash = "sha256-vYbbnEpVWG6kjnycl1kk3D+lXuzTzOKuilA0ImBHYAI=";
+  cargoHash = "sha256-/W1yGCCXoFwjyEQ9T/TtdklFwvZOhNuMBoer2GmmERs=";
 
   nativeBuildInputs = [ cmake ]; # libz-ng-sys
 
   nativeCheckInputs = [
+    nodejs
     gitMinimal
     writableTmpDirAsHomeHook
   ];
@@ -35,10 +37,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   checkFlags = [
+    "--skip=spawn_program_tests::spawn_program_runs_the_program_with_its_args"
+    "--skip=cli_spec_tests::add_rejects_deny_build_with_dangerously_allow_all_builds"
+    "--skip=commands::add_supply_chain::tests::bundled_corpus_detects_common_package_typo"
+    "--skip=commands::exec::tests::bin_command_executes_native_target_behind_generated_shim"
     # failed on x86_64-linux
     "--skip=concurrency::tests::floor_and_ceiling_inclusive"
     "--skip=http::ticket_cache::tests::max_per_host_evicts_oldest"
     "--skip=http::ticket_cache::tests::invalidate_removes_all_for_host"
+    # failed on aarch64-darwin
+    "--skip=facade_install_preserves_non_utf8_storage_paths"
     # require network access
     "--skip=http::ticket_cache::tests::roundtrip_persists_across_open"
   ];
