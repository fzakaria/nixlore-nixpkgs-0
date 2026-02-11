From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grype: 0.105.0 -> 0.108.0
Date: Wed, 11 Feb 2026 10:09:54 +0000
Message-ID: <489377.patch.d62849a06daa@nixpkgs.nixlore.dev>
In-Reply-To: <489377@nixpkgs.nixlore.dev>
References: <489377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489377/commits/d62849a06daa41e5dbfb683be4d68238c6e7035f
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anchore/grype/compare/v0.105.0...v0.108.0

Changelog: https://github.com/anchore/grype/releases/tag/v0.108.0
Signed-off-by: Dan Xin <davinci42.cn@gmail.com>
---
 pkgs/by-name/gr/grype/package.nix | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grype/package.nix b/pkgs/by-name/gr/grype/package.nix
index 4ceb101757d9..b42be09e1e2e 100644
--- a/pkgs/by-name/gr/grype/package.nix
+++ b/pkgs/by-name/gr/grype/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "grype";
-  version = "0.105.0";
+  version = "0.108.0";
 
   src = fetchFromGitHub {
     owner = "anchore";
     repo = "grype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+8fCQ/9S4qwPfq/XM5G7LdNl8VQvBxIl67RMqlB6rUI=";
+    hash = "sha256-5TYQKLVl3iM1Litp86n0aAaj3p2yKA1fbJ6bduIjfp8=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -32,7 +32,7 @@ buildGoModule (finalAttrs: {
 
   proxyVendor = true;
 
-  vendorHash = "sha256-dYtTYkSVIO5k9kkodhIUWrlNXfQNCUjTUwz4+n6IMtY=";
+  vendorHash = "sha256-8LVpcSjWdGwYv8CMuMZyaHC9+wMJNPDSNV6a8VsmA0M=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -88,6 +88,7 @@ buildGoModule (finalAttrs: {
       --replace-fail "TestSyftLocationExcludes" "SkipSyftLocationExcludes"
     substituteInPlace test/cli/cmd_test.go \
       --replace-fail "Test_descriptorNameAndVersionSet" "Skip_descriptorNameAndVersionSet"
+
     # remove tests that depend on git
     substituteInPlace test/cli/db_validations_test.go \
       --replace-fail "TestDBValidations" "SkipDBValidations"
@@ -104,6 +105,23 @@ buildGoModule (finalAttrs: {
       --replace-fail "TestVersionCmdPrintsToStdout" "SkipVersionCmdPrintsToStdout"
     substituteInPlace grype/presenter/sarif/presenter_test.go \
       --replace-fail "Test_SarifIsValid" "SkipTest_SarifIsValid"
+    substituteInPlace test/cli/config_test.go \
+      --replace-fail "Test_dpkgUseCPEsForEOLEnvVar" "SkipTest_dpkgUseCPEsForEOLEnvVar" \
+      --replace-fail "Test_rpmUseCPEsForEOLEnvVar" "SkipTest_rpmUseCPEsForEOLEnvVar"
+
+    # remove tests that access network on macos sandbox
+    substituteInPlace grype/db/v5/distribution/curator_test.go \
+      --replace-fail "Test_requireUpdateCheck" "SkipTest_requireUpdateCheck" \
+      --replace-fail "TestCuratorTimeoutBehavior" "SkipTestCuratorTimeoutBehavior" \
+      --replace-fail "Test_defaultHTTPClientHasCert" "SkipTest_defaultHTTPClientHasCert"
+    substituteInPlace cmd/grype/cli/commands/update_test.go \
+      --replace-fail "TestIsUpdateAvailable" "SkipTestIsUpdateAvailable" \
+      --replace-fail "TestFetchLatestApplicationVersion" "SkipTestFetchLatestApplicationVersion" \
+      --replace-fail "Test_UserAgent" "SkipTest_UserAgent"
+    substituteInPlace cmd/grype/cli/commands/db_list_test.go \
+      --replace-fail "Test_ListingUserAgent" "SkipTest_ListingUserAgent"
+    substituteInPlace grype/db/v6/testutil/server_test.go \
+      --replace-fail "Test_NewServer" "SkipTest_NewServer"
 
     # May fail on NixOS, probably due bug in how syft handles tmpfs.
     # See https://github.com/anchore/grype/issues/1822
