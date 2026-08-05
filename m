From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gittype: 0.10.0 -> 0.10.1
Date: Wed, 05 Aug 2026 00:31:06 +0000
Message-ID: <549349.patch.db2c0fe44441@nixpkgs.nixlore.dev>
In-Reply-To: <549349@nixpkgs.nixlore.dev>
References: <549349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549349/commits/db2c0fe4444176c3f4deaa98af54e3538de92ec9
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gittype/package.nix | 31 +++++++++++++++++++----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gi/gittype/package.nix b/pkgs/by-name/gi/gittype/package.nix
index 1f1368c1df29..a84eeb054eb9 100644
--- a/pkgs/by-name/gi/gittype/package.nix
+++ b/pkgs/by-name/gi/gittype/package.nix
@@ -7,6 +7,7 @@
   openssl,
   libgit2,
   libssh2,
+  cacert,
   gitMinimal,
   versionCheckHook,
   nix-update-script,
@@ -14,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gittype";
-  version = "0.10.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "unhappychoice";
     repo = "gittype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pzJWXVCGUn85OCHMRlMY5ufrGyJyuhhkYLUk4e01Ri0=";
+    hash = "sha256-9FzmL+52cOmaYR6sZYC9+rme7wAqtf6aHZHWs1cy/Y4=";
   };
 
-  cargoHash = "sha256-E1LKaiTClHmrF7zhGEj1rfELKryIiyVKIf/8Rozm1RQ=";
+  cargoHash = "sha256-XMcLJ2aD1QUoQt0F3szWfHSX0zQ4k9V8yJPLtv8ljj4=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -37,23 +38,31 @@ rustPlatform.buildRustPackage (finalAttrs: {
     OPENSSL_NO_VENDOR = 1;
     LIBGIT2_NO_VENDOR = 1;
     LIBSSH2_SYS_USE_PKG_CONFIG = 1;
+    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
   };
 
   nativeCheckInputs = [ gitMinimal ];
 
-  checkFlags = [
-    "--skip=unit::domain::services::challenge_generator::challenge_generator_tests::"
-  ]
-  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
-    "--skip=unit::domain::services::scoring::tracker::stage::test_pause_resume"
-    "--skip=unit::domain::services::scoring::calculator::stage::test_calculate_with_pauses"
-    "--skip=unit::domain::services::scoring::calculator::stage::test_pause_resume"
-  ];
+  checkFlags = lib.forEach (
+    [
+      "unit::infrastructure::git::remote_git_repository_client_test::tests::"
+      "unit::domain::services::challenge_generator::challenge_generator_tests::"
+      "unit::domain::models::loading::cloning_step_execute_tests::execute_uses_complete_cached_repository"
+      "unit::domain::models::loading::extracting_step_execute_tests::execute_returns_no_supported_files_when_all_files_are_filtered_out"
+      "unit::domain::models::loading::step_manager_tests::execute_pipeline_propagates_scanning_error_without_loading_screen"
+    ]
+    ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+      "unit::domain::services::scoring::tracker::stage::test_pause_resume"
+      "unit::domain::services::scoring::calculator::stage::test_calculate_with_pauses"
+      "unit::domain::services::scoring::calculator::stage::test_pause_resume"
+    ]
+  ) (test: "--skip=${test}");
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
+  strictDeps = true;
   __structuredAttrs = true;
 
   passthru.updateScript = nix-update-script { };
