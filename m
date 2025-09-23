From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copacetic: 0.10.0 -> 0.11.1
Date: Tue, 23 Sep 2025 21:27:49 +0000
Message-ID: <445643.patch.42675df683ed@nixpkgs.nixlore.dev>
In-Reply-To: <445643@nixpkgs.nixlore.dev>
References: <445643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445643/commits/42675df683ed613e5d54874c9a73fa55d64ea9c1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/project-copacetic/copacetic/releases/tag/v0.11.1
---
 pkgs/by-name/co/copacetic/package.nix | 34 ++++++++++++++++++++-------
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/co/copacetic/package.nix b/pkgs/by-name/co/copacetic/package.nix
index c8b434f33a35..369fd33a6c62 100644
--- a/pkgs/by-name/co/copacetic/package.nix
+++ b/pkgs/by-name/co/copacetic/package.nix
@@ -2,47 +2,62 @@
   lib,
   stdenv,
   buildGoModule,
+  docker,
   fetchFromGitHub,
-  nix-update-script,
   installShellFiles,
+  nix-update-script,
+  oras,
   versionCheckHook,
 }:
+
 buildGoModule rec {
   pname = "copacetic";
-  version = "0.10.0";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "project-copacetic";
     repo = "copacetic";
     tag = "v${version}";
-    hash = "sha256-aLFRhmxJ5Hj2vvdYCwALBeK0avPF/jDWUgQiSw0fFGg=";
+    hash = "sha256-kgFT+IK6zCGoGK8L/lwXyiUXCWYG7ElziPs0Q1cq+fw=";
   };
 
-  vendorHash = "sha256-+iS6nom52eofgcj/fZPVs2Eog9Un5ThSX+EBVmHTSlo=";
+  vendorHash = "sha256-qe2VJHXSYtZJlMd5R2J1NXWcXb8+cbTiDBQeN20fbEE=";
 
   nativeBuildInputs = [ installShellFiles ];
 
+  nativeCheckInputs = [
+    docker
+    oras
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   env.CGO_ENABLED = "0";
+
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/project-copacetic/copacetic/pkg/version.GitVersion=${version}"
-    "-X main.version=${version}"
+    "-X=github.com/project-copacetic/copacetic/pkg/version.GitVersion=${version}"
+    "-X=main.version=${version}"
   ];
 
   checkFlags =
     let
-      # Skip tests that require network access
+      # Skip tests that require network access and container services
       skippedTests = [
         "TestNewClient/custom_buildkit_addr"
         "TestPatch"
         "TestPlugins/docker.io"
+        "TestPatchPartialArchitectures"
+        "TestPushToRegistry"
+        "TestMultiPlatformPluginPatch"
+        "TestPodmanLoader_Load_Success"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
+
   versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
 
   postInstall = ''
@@ -58,8 +73,9 @@ buildGoModule rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://project-copacetic.github.io/copacetic/";
     description = "Tool for directly patching vulnerabilities in container images";
+    homepage = "https://project-copacetic.github.io/copacetic/";
+    changelog = "https://github.com/project-copacetic/copacetic/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     mainProgram = "copa";
     maintainers = with lib.maintainers; [ bmanuel ];
