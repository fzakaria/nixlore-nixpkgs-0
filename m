From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] stripe-cli: properly skip tests and fix for darwin sandbox
Date: Thu, 02 Oct 2025 16:47:56 +0000
Message-ID: <448032.patch.35b85dde9961@nixpkgs.nixlore.dev>
In-Reply-To: <448032@nixpkgs.nixlore.dev>
References: <448032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448032/commits/35b85dde9961c51400a5f35665737877a4595536
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stripe-cli/package.nix | 36 +++++++++++++++++++-------
 1 file changed, 26 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/st/stripe-cli/package.nix b/pkgs/by-name/st/stripe-cli/package.nix
index 47f1e6039b2b..f1da78fc4789 100644
--- a/pkgs/by-name/st/stripe-cli/package.nix
+++ b/pkgs/by-name/st/stripe-cli/package.nix
@@ -5,6 +5,8 @@
   installShellFiles,
   stdenv,
 
+  writableTmpDirAsHomeHook,
+
   buildPackages,
 }:
 
@@ -12,6 +14,9 @@ buildGoModule (finalAttrs: {
   pname = "stripe-cli";
   version = "1.31.0";
 
+  # required for tests
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "stripe";
     repo = "stripe-cli";
@@ -28,34 +33,45 @@ buildGoModule (finalAttrs: {
     "-X github.com/stripe/stripe-cli/pkg/version.Version=${finalAttrs.version}"
   ];
 
+  nativeCheckInputs = [
+    # required by pkg/rpcservice/sample_create_test.go
+    writableTmpDirAsHomeHook
+  ];
+
   preCheck = ''
     # the tests expect the Version ldflag not to be set
     unset ldflags
-
-    # requires internet access
-    rm pkg/cmd/plugin_cmds_test.go
-    rm pkg/cmd/resources_test.go
-    rm pkg/cmd/root_test.go
-
-    # TODO: no clue why it's broken (1.17.1), remove for now.
-    rm pkg/login/client_login_test.go
-    rm pkg/git/editor_test.go
-    rm pkg/rpcservice/sample_create_test.go
   ''
   +
     lib.optionalString
       (
         # delete plugin tests on all platforms but exact matches
         # https://github.com/stripe/stripe-cli/issues/850
+        # https://github.com/stripe/stripe-cli/blob/e3020d2e2df9c731b2f51df3aa53bf16383e863f/pkg/plugins/test_artifacts/plugins.toml
         !lib.lists.any (platform: lib.meta.platformMatch stdenv.hostPlatform platform) [
           "x86_64-linux"
           "x86_64-darwin"
+          "aarch64-darwin"
         ]
       )
       ''
         rm pkg/plugins/plugin_test.go
       '';
 
+  checkFlags =
+    let
+      skippedTests = [
+        # network access
+        "TestConflictWithPluginCommand"
+        "TestLogin"
+
+        # not providing git or the various editors it wants to call
+        "TestGetOpenEditorCommand"
+        "TestGetDefaultGitEditor"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
   postInstall =
     let
       inherit (finalAttrs.meta) mainProgram;
