From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harbor-cli: modernize
Date: Wed, 19 Aug 2026 03:10:13 +0000
Message-ID: <554161.patch.5facb0bd9ea1@nixpkgs.nixlore.dev>
In-Reply-To: <554161@nixpkgs.nixlore.dev>
References: <554161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554161/commits/5facb0bd9ea18a33380c3e8b3e21610b1737dd27
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ha/harbor-cli/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ha/harbor-cli/package.nix b/pkgs/by-name/ha/harbor-cli/package.nix
index 2b78178f36c8..cfb35a03ceef 100644
--- a/pkgs/by-name/ha/harbor-cli/package.nix
+++ b/pkgs/by-name/ha/harbor-cli/package.nix
@@ -3,8 +3,8 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
-  testers,
   installShellFiles,
+  versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
@@ -12,6 +12,8 @@ buildGoModule (finalAttrs: {
   pname = "harbor-cli";
   version = "0.0.26";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "goharbor";
     repo = "harbor-cli";
@@ -33,7 +35,6 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
     "-X github.com/goharbor/harbor-cli/cmd/harbor/internal/version.Version=${finalAttrs.version}"
   ];
 
@@ -46,10 +47,13 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/harbor completion zsh)
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    command = "HOME=\"$(mktemp -d)\" harbor version";
-  };
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
 
   meta = {
     homepage = "https://github.com/goharbor/harbor-cli";
