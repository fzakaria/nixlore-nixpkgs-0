From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scaleway-cli: 2.42.0 -> 2.46.0
Date: Wed, 26 Nov 2025 10:56:43 +0000
Message-ID: <465223.patch.23be7503aba2@nixpkgs.nixlore.dev>
In-Reply-To: <465223@nixpkgs.nixlore.dev>
References: <465223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465223/commits/23be7503aba2c4c268569fa4c7f3364688a56b25
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4dd90b206aa13c7267b2ac1adc275e5cc34a8d7f)
---
 pkgs/by-name/sc/scaleway-cli/package.nix | 77 ++++++++++++------------
 1 file changed, 39 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/sc/scaleway-cli/package.nix b/pkgs/by-name/sc/scaleway-cli/package.nix
index d4ea3049fe43..2ceadef98100 100644
--- a/pkgs/by-name/sc/scaleway-cli/package.nix
+++ b/pkgs/by-name/sc/scaleway-cli/package.nix
@@ -1,69 +1,70 @@
 {
+  stdenv,
   lib,
   fetchFromGitHub,
   buildGoModule,
+  installShellFiles,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "scaleway-cli";
-  version = "2.42.0";
+  version = "2.46.0";
 
   src = fetchFromGitHub {
     owner = "scaleway";
     repo = "scaleway-cli";
-    rev = "v${version}";
-    sha256 = "sha256-bLttAE8IXTeIZ70wxBGxwozI2DVrdFnHdrCS3PL9UHA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kmLXChIzz3VRnD6zw0JrPMIRpkVsderd2CC0ytwx47k=";
   };
 
-  vendorHash = "sha256-ivjTL/eiQmj8228VYlgoRzjw9pt6QiwnsXKyjIXfc3M=";
+  vendorHash = "sha256-PBHsVMWamtAdojBicxshwilrETrP9hyy9Vq8YRMVzyM=";
+
+  env.CGO_ENABLED = 0;
 
   ldflags = [
+    "-s"
     "-w"
-    "-extldflags"
-    "-static"
-    "-X main.Version=${version}"
-    "-X main.GitCommit=ref/tags/${version}"
+    "-X main.Version=${finalAttrs.src.tag}"
+    "-X main.GitCommit=${finalAttrs.src.rev}"
     "-X main.GitBranch=HEAD"
-    "-X main.BuildDate=unknown"
+    "-X main.BuildDate=1970-01-01T00:00:00Z"
+  ];
+
+  subPackages = [
+    "cmd/scw"
+    "commands/..."
+    "core/..."
+    "internal/..."
   ];
 
-  doCheck = true;
+  nativeBuildInputs = [ installShellFiles ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
-  # Some tests require access to scaleway's API, failing when sandboxed
-  preCheck = ''
-    substituteInPlace core/bootstrap_test.go \
-      --replace-warn "TestInterruptError" "SkipInterruptError"
-    substituteInPlace internal/e2e/errors_test.go \
-      --replace-warn "TestStandardErrors" "SkipStandardErrors"
-    substituteInPlace internal/e2e/human_test.go \
-      --replace-warn "TestTestCommand" "SkipTestCommand" \
-      --replace-warn "TestHumanCreate" "SkipHumanCreate" \
-      --replace-warn "TestHumanList" "SkipHumanList" \
-      --replace-warn "TestHumanUpdate" "SkipHumanUpdate" \
-      --replace-warn "TestHumanGet" "SkipHumanGet" \
-      --replace-warn "TestHumanDelete" "SkipHumanDelete"
-    substituteInPlace internal/e2e/sdk_errors_test.go \
-      --replace-warn "TestSdkStandardErrors" "SkipSdkStandardErrors"
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    $out/bin/scw autocomplete script basename=scw shell=bash >scw.bash
+    $out/bin/scw autocomplete script basename=scw shell=fish >scw.fish
+    echo '#compdef scw' >scw.zsh
+    $out/bin/scw autocomplete script basename=scw shell=zsh >>scw.zsh
+    installShellCompletion scw.{bash,fish,zsh}
   '';
 
   doInstallCheck = true;
+  versionCheckProgramArg = "version";
 
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    $out/bin/scw --help
-
-    runHook postInstallCheck
-  '';
+  __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
-    description = "Interact with Scaleway API from the command line";
+  meta = {
+    description = "Command Line Interface for Scaleway";
     homepage = "https://github.com/scaleway/scaleway-cli";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       nickhu
       techknowlogick
       kashw2
     ];
+    mainProgram = "scw";
   };
-}
+})
