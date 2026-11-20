From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gate: 0.65.0 -> 0.82.3
Date: Fri, 20 Nov 2026 18:38:28 +0000
Message-ID: <590953.patch.194d4b46c708@nixpkgs.nixlore.dev>
In-Reply-To: <590953@nixpkgs.nixlore.dev>
References: <590953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590953/commits/194d4b46c7083e8d31eeee39cdf89c655db985a9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ga/gate/package.nix | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gate/package.nix b/pkgs/by-name/ga/gate/package.nix
index 721bfe3643dc..818690c08eab 100644
--- a/pkgs/by-name/ga/gate/package.nix
+++ b/pkgs/by-name/ga/gate/package.nix
@@ -2,26 +2,48 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "gate";
-  version = "0.65.0";
+  version = "0.82.3";
 
   src = fetchFromGitHub {
     owner = "minekube";
     repo = "gate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FvwwVx2b4TB0gVfeWhygAJABea/u7dsgz1iHa0U+E5g=";
+    hash = "sha256-iD2IbmhEOweBqbnX1oEfn5YjlnS/Ay5/IyxkOQ6W/dc=";
   };
 
-  vendorHash = "sha256-487PKbLfeiB2IRWGvclp/M76RprVYcaE2v8FCqlPX9I=";
+  # go mod vendor fails on geyserlite and vialite: their optional //go:embed assets
+  # (behind the geyserlite_embed and vialite_embed build tags) aren't in the modules
+  proxyVendor = true;
+  vendorHash = "sha256-3PRurHB8hY/nfumXXW8W4oW/TNA4r98rlc6ROFEd8iQ=";
 
   ldflags = [
     "-s"
     "-w"
+    "-X go.minekube.com/gate/pkg/version.Version=${finalAttrs.version}"
   ];
 
+  # tests bind UDP ports
+  __darwinAllowLocalNetworking = true;
+
+  checkFlags =
+    let
+      # these tests of upstream's CI and release scripts create helper scripts with a
+      # /usr/bin/env shebang, which doesn't exist in the sandbox
+      skippedTests = [
+        "TestLintWrapperSelfTestRuns"
+        "TestPublishImagesFailsClosedOnANonTransientFailure"
+        "TestPublishImagesRetriesOnlyTheRegistryReadAfterWriteRace"
+        "TestPublishImagesRetryIsBounded"
+        "TestVerifyPublishedImagesIsFailClosed"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
   # this test requires network access, therefore it should not be run
   preCheck = ''
     rm ./pkg/edition/bedrock/geyser/managed/download_test.go
@@ -29,6 +51,9 @@ buildGoModule (finalAttrs: {
 
   excludedPackages = [ ".web" ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "High-Performance, Low-Memory, Lightweight, Extensible Minecraft Reverse Proxy";
     longDescription = ''
