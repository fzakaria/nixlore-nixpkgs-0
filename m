From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glab: 1.114.0 -> 1.126.0
Date: Thu, 29 Oct 2026 02:17:57 +0000
Message-ID: <580346.patch.f2f3fff3f850@nixpkgs.nixlore.dev>
In-Reply-To: <580346@nixpkgs.nixlore.dev>
References: <580346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580346/commits/f2f3fff3f850b40a5eb2061fd95a53fe8293517b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/gitlab-org/cli/-/releases/v1.126.0

Diff: https://gitlab.com/gitlab-org/cli/-/compare/v1.114.0...v1.126.0
---
 pkgs/by-name/gl/glab/package.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index 47c69b4cbd28..9ab48d7ac03f 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitLab,
   installShellFiles,
   makeBinaryWrapper,
@@ -11,15 +11,17 @@
   gitMinimal,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "glab";
-  version = "1.114.0";
+  version = "1.126.0";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V396Fo7YSd5TL/EO82WoF3b+mWlBtrT2kTVCysm5sGs=";
+    hash = "sha256-Lzp0up2KJTrBQTMuEl3neV+ty1RM5ZGgLgPAfIl16C0=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -28,7 +30,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-UvdML7WKMFJwRqscXhladUDxVXwAWaisWc8c6B1wJNg=";
+  vendorHash = "sha256-8JesLR9Wg2uMDfdhw6FhvGgoJQ7oMCCDzb6Paag2qjs=";
 
   ldflags = [
     "-s"
@@ -66,6 +68,17 @@ buildGoModule (finalAttrs: {
     git init
   '';
 
+  checkFlags =
+    let
+      # Skip tests that require network access
+      skippedTests = [
+        "Test_addTelemetryHook"
+        "Test_buildTelemetryEvent"
+        "Test_sendTelemetryData"
+      ];
+    in
+    [ "-skip=^(${lib.concatStringsSep "|" skippedTests})" ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [
     gitMinimal
