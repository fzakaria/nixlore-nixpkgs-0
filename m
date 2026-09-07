From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pulumi: 3.255.0 -> 3.263.0
Date: Mon, 07 Sep 2026 14:25:15 +0000
Message-ID: <560902.patch.a3b1c0f1858d@nixpkgs.nixlore.dev>
In-Reply-To: <560902@nixpkgs.nixlore.dev>
References: <560902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560902/commits/a3b1c0f1858de884f8cc5046301da08777a06724
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `pulumi`, as well as all derivations which reuse its `src` and
`version` (pulumi-go, pulumi-nodejs, pulumi-python vendorHash bumps).

Skip nine new `pulumi new` tests that require `pulumi-language-yaml`.

Changelog: https://github.com/pulumi/pulumi/blob/v3.261.0/CHANGELOG.md

Assisted-by: Claude Code (Claude Fable 5.1)
Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>
---
 pkgs/by-name/pu/pulumi/package.nix                | 15 ++++++++++++---
 .../pu/pulumi/plugins/pulumi-go/package.nix       |  2 +-
 .../pu/pulumi/plugins/pulumi-nodejs/package.nix   |  2 +-
 .../pu/pulumi/plugins/pulumi-python/package.nix   |  2 +-
 4 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
index 6fafa4165374..ed87c84b75c7 100644
--- a/pkgs/by-name/pu/pulumi/package.nix
+++ b/pkgs/by-name/pu/pulumi/package.nix
@@ -17,18 +17,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pulumi";
-  version = "3.255.0";
+  version = "3.263.0";
 
   src = fetchFromGitHub {
     owner = "pulumi";
     repo = "pulumi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G1AC+vPxCJRt6Iv82Y37rONgeE9E3eiEZdrqRBc4Gcs=";
+    hash = "sha256-rQGmzW8RnVLpyxNs03kL4mSg/1tIvw8f4T2jGZ+khnQ=";
     # Some tests rely on checkout directory name
     name = "pulumi";
   };
 
-  vendorHash = "sha256-aUnqpnf1Svy8hbp6s+sZvQ5sA3FSt59VnhuVyoggi2s=";
+  vendorHash = "sha256-6BR4KFM5DkGwqIW4omRZHsq2AfJ9/r0gr6qxtKXFxc8=";
 
   sourceRoot = "${finalAttrs.src.name}/pkg";
 
@@ -105,6 +105,15 @@ buildGoModule (finalAttrs: {
         # Requires pulumi-yaml
         "TestProjectNameDefaults"
         "TestProjectNameOverrides"
+        "TestGuidedNewAcceptSkipsAllPrompts"
+        "TestGuidedNewDeclineRepromptsPrefilled"
+        "TestGuidedNewDeclineDoesNotReofferFlagConfig"
+        "TestGuidedNewNoDefaultConfigAskedBeforeBlock"
+        "TestGuidedNewSecretConfigIsMaskedAndEncrypted"
+        "TestGuidedNewCollidingDefaultNameAsksThenConfirms"
+        "TestGuidedNewExistingStackNameAsksBeforeBlock"
+        "TestGeneratingProjectWithExistingArgsSpecifiedNameSucceeds"
+        "TestGeneratingProjectWithExistingPromptedNameSucceeds"
 
         # Downloads pulumi-resource-random from Pulumi plugin registry.
         "TestPluginInstallCancellation"
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
index bb081087c05c..101516cda4e5 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
@@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sdk/go/pulumi-language-go";
 
-  vendorHash = "sha256-rDrxbojnaywJ9JDjQi2GrHw33wYHnP2vWXNfJIay5rs=";
+  vendorHash = "sha256-yKW2XGjNVFPBhM63odkSx8953HTwDz0aeDK9icIJ5YQ=";
 
   ldflags = [
     "-s"
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
index d61985bb3157..59fe359bbb0d 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sdk/nodejs/cmd/pulumi-language-nodejs";
 
-  vendorHash = "sha256-41+98hPcHS6AkTpr0hhof6+2t9+2EmSRXW9zbKCTUlI=";
+  vendorHash = "sha256-z5DBSC+61DGgrgMe/YhtNz/qlxf3NTy8y9fkWBadNCg=";
 
   ldflags = [
     "-s"
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
index 23d6d4d8ebcc..96d074975b50 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sdk/python/cmd/pulumi-language-python";
 
-  vendorHash = "sha256-p5H9y9FtyV2McUiM1naobuXRogjLwlwARmzB5nWWj0g=";
+  vendorHash = "sha256-nm9749kcfio/q2Y5XxqdiQ8IwLP/2jjZOEBF9SCyJAA=";
 
   ldflags = [
     "-s"
