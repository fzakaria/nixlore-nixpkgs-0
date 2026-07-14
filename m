From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flytectl: modernize slightly
Date: Tue, 14 Jul 2026 06:56:21 +0000
Message-ID: <541717.patch.3ac420d2fc24@nixpkgs.nixlore.dev>
In-Reply-To: <541717@nixpkgs.nixlore.dev>
References: <541717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541717/commits/3ac420d2fc248736ed1ea16ee6a5bbbee6ace2bf
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fl/flytectl/package.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
index 4a284a00ad29..3ade4a01878d 100644
--- a/pkgs/by-name/fl/flytectl/package.nix
+++ b/pkgs/by-name/fl/flytectl/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
-  stdenv,
-  testers,
-  flytectl,
+  versionCheckHook,
 }:
+
 buildGoModule (finalAttrs: {
   pname = "flytectl";
   version = "0.9.8";
@@ -28,7 +28,6 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
     "-X github.com/flyteorg/flyte/flytestdlib/version.Version=v${finalAttrs.version}"
     "-X github.com/flyteorg/flyte/flytestdlib/version.Build=${finalAttrs.src.tag}"
     "-X github.com/flyteorg/flyte/flytestdlib/version.BuildTime=1970-01-01"
@@ -36,9 +35,6 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  # Tests require network and file system access
-  doCheck = false;
-
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd flytectl \
       --bash <($out/bin/flytectl completion bash) \
@@ -46,11 +42,11 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/flytectl completion zsh)
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    command = "flytectl version";
-    version = "v${finalAttrs.version}";
-  };
+  doCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
 
   meta = {
     description = "Command-line interface for Flyte, a cloud-native workflow orchestration platform";
