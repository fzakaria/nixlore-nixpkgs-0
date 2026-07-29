From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_pulumi:_3.253.0_=E2=86=92_3.255.0?=
Date: Wed, 29 Jul 2026 12:26:52 +0000
Message-ID: <547072.patch.278ba8ab179a@nixpkgs.nixlore.dev>
In-Reply-To: <547072@nixpkgs.nixlore.dev>
References: <547072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547072/commits/278ba8ab179acc94e36b0506ed47309ee665adc6
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/package.nix                   | 12 +++++++++---
 pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix |  2 +-
 .../pu/pulumi/plugins/pulumi-nodejs/package.nix      |  2 +-
 .../pu/pulumi/plugins/pulumi-python/package.nix      |  2 +-
 pkgs/development/python-modules/pulumi/default.nix   | 10 ----------
 5 files changed, 12 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
index bf0dd8db26b7..be6bc880e185 100644
--- a/pkgs/by-name/pu/pulumi/package.nix
+++ b/pkgs/by-name/pu/pulumi/package.nix
@@ -17,18 +17,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pulumi";
-  version = "3.253.0";
+  version = "3.255.0";
 
   src = fetchFromGitHub {
     owner = "pulumi";
     repo = "pulumi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZwK9IXuKD583MJ+6VG9CsrEIwh4aJGBlCXys/TYfrmg=";
+    hash = "sha256-G1AC+vPxCJRt6Iv82Y37rONgeE9E3eiEZdrqRBc4Gcs=";
     # Some tests rely on checkout directory name
     name = "pulumi";
   };
 
-  vendorHash = "sha256-5HYYesdKfZqCqDNrD2LZc25hxrczxRV/jsMXWeFT6fc=";
+  vendorHash = "sha256-aUnqpnf1Svy8hbp6s+sZvQ5sA3FSt59VnhuVyoggi2s=";
 
   sourceRoot = "${finalAttrs.src.name}/pkg";
 
@@ -86,6 +86,10 @@ buildGoModule (finalAttrs: {
         "TestNewCmdYesWritesMinimalPulumiYAMLWithExplicitName"
         "TestNewCmdYesSanitizesDefaultDirectoryName"
         "TestNewCmdYesUsesCurrentDirectoryNameByDefault"
+        "TestRetrieveStandardTemplate"
+        "TestRetrieveHttpsTemplate"
+        "TestRetrieveNonExistingTemplate"
+        "TestRetrieveNonExistingTemplateSimilar"
 
         # Connects to https://api.pulumi.com/…
         "TestGetLatestPluginIncludedVersion"
@@ -153,6 +157,8 @@ buildGoModule (finalAttrs: {
         # Requires invoking pulumi binary.
         "TestDecryptEncryptedLog"
         "TestDecryptGzipLog"
+        "TestShareEncryptedLogIntegration"
+        "TestShareGzipLogIntegration"
 
         # Requires unavailable access token.
         "TestRunNewYesWithAILanguage"
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
index 41e29c144084..bb081087c05c 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
@@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sdk/go/pulumi-language-go";
 
-  vendorHash = "sha256-NTIOTy6pLJgnxI6AP87Nfljr551fvih/b9c59VYg3PA=";
+  vendorHash = "sha256-rDrxbojnaywJ9JDjQi2GrHw33wYHnP2vWXNfJIay5rs=";
 
   ldflags = [
     "-s"
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
index a164d2c7f096..1c665792e382 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sdk/nodejs/cmd/pulumi-language-nodejs";
 
-  vendorHash = "sha256-q+7Qm3HL2avVtx29Cz066BOD7tgyukEwj1FinzmEdw8=";
+  vendorHash = "sha256-41+98hPcHS6AkTpr0hhof6+2t9+2EmSRXW9zbKCTUlI=";
 
   ldflags = [
     "-s"
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
index fb2483779a2d..6a25d7d06bdd 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sdk/python/cmd/pulumi-language-python";
 
-  vendorHash = "sha256-JlfRmBrowYYcKG+lkG6DCxWIibb0V1NVbpgPT86iRFU=";
+  vendorHash = "sha256-p5H9y9FtyV2McUiM1naobuXRogjLwlwARmzB5nWWj0g=";
 
   ldflags = [
     "-s"
diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
index 220dc44bbe2b..098e9976ccd6 100644
--- a/pkgs/development/python-modules/pulumi/default.nix
+++ b/pkgs/development/python-modules/pulumi/default.nix
@@ -76,16 +76,6 @@ buildPythonPackage {
     pulumi-python
   ];
 
-  disabledTestPaths = [
-    # To be removed in v3.255.0; see https://github.com/pulumi/pulumi/issues/24048#issuecomment-5077378071
-    "lib/test/test_deprecated.py::DeprecatedTests::test_non_deprecated_can_be_called"
-    "lib/test/test_deprecated.py::DeprecatedTests::test_deprecated_can_be_called"
-    "lib/test/test_deprecated.py::DeprecatedTests::test_deprecated_can_passthrough"
-    "lib/test/test_deprecated.py::DeprecatedTests::test_deprecated_prints_warnings"
-    "lib/test/runtime/test_resource_dep_cycle.py"
-    "lib/test/test_broken_dynamic_provider.py"
-  ];
-
   # CheckPhase script based on:
   # https://github.com/pulumi/pulumi/blob/0acaf8060640fdd892abccf1ce7435cd6aae69fe/sdk/python/scripts/test_fast.sh#L10-L11
   # https://github.com/pulumi/pulumi/blob/0acaf8060640fdd892abccf1ce7435cd6aae69fe/sdk/python/scripts/test_fast.sh#L16
