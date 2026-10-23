From: "Ivan Richter" <ivan@anriku.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hk: 2.0.1 -> 2.8.1
Date: Fri, 23 Oct 2026 19:33:33 +0000
Message-ID: <578011.patch.717ef31836d6@nixpkgs.nixlore.dev>
In-Reply-To: <578011@nixpkgs.nixlore.dev>
References: <578011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578011/commits/717ef31836d6074e858b712102242c045969a1d7
X-GitHub-Login: IvanRichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ivan Richter <ivan@anriku.com>
---
 pkgs/by-name/hk/hk/package.nix | 84 ++++++++++++++++++++++++++--------
 1 file changed, 64 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/hk/hk/package.nix b/pkgs/by-name/hk/hk/package.nix
index 6f1bbe5b0bc4..8f672cc9a100 100644
--- a/pkgs/by-name/hk/hk/package.nix
+++ b/pkgs/by-name/hk/hk/package.nix
@@ -7,15 +7,19 @@
   versionCheckHook,
   nix-update-script,
   pkg-config,
+  pkl,
+  python3,
   libgit2,
   openssl,
-  usage,
+  cacert,
   gitMinimal,
+  writableTmpDirAsHomeHook,
+  runCommand,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hk";
-  version = "2.0.1";
+  version = "2.8.1";
 
   __structuredAttrs = true;
 
@@ -23,15 +27,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jdx";
     repo = "hk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Rfl4Ssps+2PUcwj01+srDFPjMq78ec4XWmhgMlbq7iM=";
+    hash = "sha256-LTF9bklF2bqqhTpgXQ/SSeZuoWALTOXXi3bmBvX0PHM=";
   };
 
-  cargoHash = "sha256-P6RV8R1hRPkBX0iAfNEiFAuVdcUfg3PpsZ1YB7s2B3E=";
+  cargoHash = "sha256-l7BJvy4jtJAoNIVFCLZnPxqA6W6lPAHhXbY4j9E3eNo=";
 
   nativeBuildInputs = [
     installShellFiles
     pkg-config
-    usage
+    pkl
+    python3
   ];
 
   buildInputs = [
@@ -39,21 +44,32 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
-  # Some tests build fixture repositories by shelling out to git.
-  nativeCheckInputs = [ gitMinimal ];
-
-  # These tests require external dependencies and are fragile -- skipping.
-  checkFlags = [
-    "--skip=cli::init::detector::tests::test_detect_builtins_with_cargo_toml"
-    "--skip=cli::init::detector::tests::test_detect_builtins_with_package_json"
-    "--skip=cli::init::detector::tests::test_detect_eslint_with_contains"
-    "--skip=cli::init::detector::tests::test_detect_shell_scripts"
-    "--skip=cli::util::python_check_ast::tests::test_invalid_python"
-    "--skip=settings::tests::test_settings_builder_fluent_api"
-    "--skip=settings::tests::test_settings_from_config"
-    "--skip=settings::tests::test_settings_snapshot_caching"
+  # Generate Builtins.pkl and metadata missing from the source archive
+  preBuild = ''
+    python3 scripts/gen_builtins.py
+  '';
+
+  env = {
+    HK_REQUIRE_EMBEDDED_PKL = "1";
+    LIBGIT2_NO_VENDOR = 1;
+  };
+
+  nativeCheckInputs = [
+    # reqwest needs a CA bundle even for local Pkl modules
+    cacert
+    # Some tests build fixture repositories by shelling out to git
+    gitMinimal
+    writableTmpDirAsHomeHook
   ];
 
+  preCheck = ''
+    # Some tests expect to run in a Git repo
+    git init --quiet
+  '';
+
+  # Pkl HTTP tests bind to localhost
+  __darwinAllowLocalNetworking = true;
+
   cargoBuildFlags = [
     "--bin"
     "hk"
@@ -64,14 +80,42 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+  # Generate completions after patchelf to avoid ETXTBSY
+  postFixup = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd hk \
       --bash <($out/bin/hk completion bash) \
       --fish <($out/bin/hk completion fish) \
       --zsh <($out/bin/hk completion zsh)
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.init =
+      runCommand "hk-init"
+        {
+          nativeBuildInputs = [
+            finalAttrs.finalPackage
+            cacert
+            gitMinimal
+            writableTmpDirAsHomeHook
+          ];
+        }
+        ''
+          export HK_PKL_OFFLINE=1
+          export HK_PKL_CACHE_DIR="$TMPDIR/pkl-cache"
+
+          mkdir repo
+          cd repo
+          git init --quiet
+          echo '{}' > biome.jsonc
+
+          hk init
+          grep -F 'Builtins.biome' hk.pkl
+          hk validate
+
+          touch "$out"
+        '';
+  };
 
   meta = {
     description = "Tool for managing git hooks";
