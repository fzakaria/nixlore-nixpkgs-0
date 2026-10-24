From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubesec: migrate to versionCheckHook
Date: Sat, 24 Oct 2026 16:26:33 +0000
Message-ID: <578371.patch.c95744e1db91@nixpkgs.nixlore.dev>
In-Reply-To: <578371@nixpkgs.nixlore.dev>
References: <578371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578371/commits/c95744e1db91931fbf2e750ddff87efc2a3835d3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubesec/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ku/kubesec/package.nix b/pkgs/by-name/ku/kubesec/package.nix
index 14f9e5dbe1ba..42fd14620550 100644
--- a/pkgs/by-name/ku/kubesec/package.nix
+++ b/pkgs/by-name/ku/kubesec/package.nix
@@ -4,6 +4,7 @@
   buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
 }:
 
 buildGo127Module (finalAttrs: {
@@ -23,6 +24,8 @@ buildGo127Module (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   ldflags = [
     "-s"
     "-X=github.com/controlplaneio/kubesec/v${lib.versions.major finalAttrs.version}/cmd.version=v${finalAttrs.version}"
@@ -31,6 +34,8 @@ buildGo127Module (finalAttrs: {
   # Tests wants to download the kubernetes schema for use with kubeval
   doCheck = false;
 
+  versionCheckProgramArg = [ "version" ];
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd kubesec \
       --bash <($out/bin/kubesec completion bash) \
@@ -39,14 +44,6 @@ buildGo127Module (finalAttrs: {
   '';
 
   doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    $out/bin/kubesec --help
-    $out/bin/kubesec version | grep "${finalAttrs.version}"
-
-    runHook postInstallCheck
-  '';
 
   meta = {
     description = "Security risk analysis tool for Kubernetes resources";
