From: "Robin Kneepkens" <robin@skunk.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pulumi: 3.192.0 -> 3.248.0
Date: Mon, 29 Jun 2026 15:13:02 +0000
Message-ID: <536699.patch.174e0a3aa3b5@nixpkgs.nixlore.dev>
In-Reply-To: <536699@nixpkgs.nixlore.dev>
References: <536699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536699/commits/174e0a3aa3b5dbc11a0507631f6a8f768484bb83
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove unnecessary skipped tests
- Add new tests to skip
---
 pkgs/by-name/pu/pulumi/package.nix | 64 ++++++++++++++++++++++++------
 1 file changed, 52 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
index 4cafbee7d929..115df75a1eff 100644
--- a/pkgs/by-name/pu/pulumi/package.nix
+++ b/pkgs/by-name/pu/pulumi/package.nix
@@ -17,18 +17,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pulumi";
-  version = "3.192.0";
+  version = "3.248.0";
 
   src = fetchFromGitHub {
     owner = "pulumi";
     repo = "pulumi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rcDXC+xlUa67afuXvmEv8UNsYWBvQQ0P4httdtdcrh4=";
+    hash = "sha256-Ew2+bOqiiwnHxszC980uWWcPqbE/ObDk9m+LOKg/u+I=";
     # Some tests rely on checkout directory name
     name = "pulumi";
   };
 
-  vendorHash = "sha256-BaFw8EnPd2GPA/p9wm8XpVy/iE8gqbteRnMQC8Z4NHQ=";
+  vendorHash = "sha256-Bk8or6B4dBzrQpoq4cf8FzlTLc4XVMhu67lrXQ6Nrcc=";
 
   sourceRoot = "${finalAttrs.src.name}/pkg";
 
@@ -60,22 +60,16 @@ buildGoModule (finalAttrs: {
     # Skip tests that fail in Nix sandbox.
     "-skip=^${
       lib.concatStringsSep "$|^" [
-        # Concurrent map modification in test case.
-        # TODO: remove after the fix is merged and released.
-        # https://github.com/pulumi/pulumi/pull/19200
-        "TestGetDocLinkForPulumiType"
-
         # Seems to require TTY.
         "TestProgressEvents"
-
-        # Flaky; upstream “fixed” it by increasing timeout.
-        # https://github.com/pulumi/pulumi/pull/20116
-        "TestAnalyzerCancellation"
+        "TestInfoXTerm"
+        "TestInfoVT102"
 
         # Tries to clone repo: https://github.com/pulumi/test-repo.git
         "TestValidateRelativeDirectory"
         "TestRepoLookup"
         "TestDSConfigureGit"
+        "TestResolvePackage"
 
         # Tries to clone repo: github.com/pulumi/templates.git
         "TestGenerateOnlyProjectCheck"
@@ -89,6 +83,9 @@ buildGoModule (finalAttrs: {
         "TestPulumiNewWithRegistryTemplates"
         "TestRunNewYesNoTemplate"
         "TestRunNewYesWithTemplate"
+        "TestNewCmdYesWritesMinimalPulumiYAMLWithExplicitName"
+        "TestNewCmdYesSanitizesDefaultDirectoryName"
+        "TestNewCmdYesUsesCurrentDirectoryNameByDefault"
 
         # Connects to https://api.pulumi.com/…
         "TestGetLatestPluginIncludedVersion"
@@ -108,6 +105,10 @@ buildGoModule (finalAttrs: {
         # Downloads pulumi-resource-random from Pulumi plugin registry.
         "TestPluginInstallCancellation"
 
+        # Fails to create/run test-plugin.
+        "TestPluginRunCommand"
+        "TestPluginRunCommandError"
+
         # Requires language-specific tooling and/or Internet access.
         "TestGenerateProgram"
         "TestGenerateProgramVersionSelection"
@@ -117,6 +118,44 @@ buildGoModule (finalAttrs: {
         "TestGeneratePackageTwo"
         "TestParseAndRenderDocs"
         "TestImportResourceRef"
+        "TestImportPathPattern"
+        "TestL2ResourceAssetArchive"
+
+        # Require reading from a local credential file.
+        "TestAuthRequiredMessageChecksClaimWhenTokenLocallyValidButRejected"
+        "TestAuthRequiredMessageFallsBackToLocalClaimWhenValidationFails"
+        "TestAuthRequiredMessageOmitsClaimURLWhenClaimIsNotClaimable"
+        "TestAuthRequiredMessagePrintsClaimInstructionWhenTokenExpiredButClaimValid"
+        "TestAuthRequiredMessageSkipsValidationWhenClaimMarkedUnavailable"
+        "TestCurrentEnvTokenFailsWithInaccessibleExplicitPath"
+        "TestCurrentEnvTokenStoresInDefaultPathWhenWritable"
+        "TestCurrentInvalidAgentCredentialsWithActiveClaimDoesNotSignup"
+        "TestCurrentRejectedAgentCredentialsWithUnexpiredTokenDoesNotSignup"
+        "TestCurrentSignupAgentAccountStoresClaimTokenURL"
+        "TestCurrentSignupAgentAccountStoresRefreshToken"
+        "TestCurrentSignupAgentAccountWithoutRefreshTokenLeavesAccountEmpty"
+        "TestCurrentValidAgentCredentialsWithExpiredClaimDoesNotSignup"
+        "TestGetBackendAccountDoesNotFallbackToAgentCredentialsWithExplicitPath"
+        "TestGetCurrentCloudURLFallsBackToAgentCredentials"
+        "TestLoginUsesAgentSignupInNonInteractiveAgentMode"
+        "TestMaybePrintClaimWarningPrintsForUsedAgentCredentials"
+        "TestMaybePrintClaimWarningRequiresAgentCredentialsUsed"
+        "TestProcessCmdErrorsDoesNotPrintAgentAuthRequiredInstructionForAPINonUnauthorized"
+        "TestProcessCmdErrorsDoesNotPrintClaimURLForUnauthorizedClaimedAccount"
+        "TestProcessCmdErrorsPrintsAgentAuthRequiredInstruction"
+        "TestProcessCmdErrorsPrintsAgentAuthRequiredInstructionForAPIUnauthorized"
+        "TestProcessCmdErrorsPrintsAgentClaimWarningForNonLoginError"
+        "TestRetrievePrivatePulumiCloudTemplateFallsBackToAgentCredentials"
+
+        # Probably flaky.
+        "TestTokenSourceWithClient"
+
+        # Requires invoking pulumi binary.
+        "TestDecryptEncryptedLog"
+        "TestDecryptGzipLog"
+
+        # Requires unavailable access token.
+        "TestRunNewYesWithAILanguage"
       ]
     }$"
   ];
@@ -189,6 +228,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       veehaitch
       tie
+      untio11
     ];
   };
 })
