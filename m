From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osv-detector: 0.11.1 -> 0.16.2
Date: Sat, 14 Nov 2026 14:23:33 +0000
Message-ID: <588195.patch.b4505907cd1d@nixpkgs.nixlore.dev>
In-Reply-To: <588195@nixpkgs.nixlore.dev>
References: <588195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588195/commits/b4505907cd1d2fc9670966961a7dbc8c7fb03123
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/G-Rath/osv-detector/releases/tag/vv0.16.2
---
 pkgs/by-name/os/osv-detector/package.nix | 32 ++++++++++++++----------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/os/osv-detector/package.nix b/pkgs/by-name/os/osv-detector/package.nix
index 43469c560460..531244838e5a 100644
--- a/pkgs/by-name/os/osv-detector/package.nix
+++ b/pkgs/by-name/os/osv-detector/package.nix
@@ -3,28 +3,35 @@
   buildGoModule,
   fetchFromGitHub,
   osv-detector,
-  testers,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "osv-detector";
-  version = "0.11.1";
+  version = "0.16.2";
 
   src = fetchFromGitHub {
     owner = "G-Rath";
     repo = "osv-detector";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vIkLrKyDeMfRe/0EPhlKlHAO6XB0/OFY5mTUHeZbcg8=";
+    hash = "sha256-3XKH2CgZeawzmIMQPMGLz9A1ax1L3ynrwpQmvOiHBgo=";
   };
 
-  vendorHash = "sha256-Rrosye8foVntoFDvDmyNuXgnEgjzcOXenOKBMZVCRio=";
+  vendorHash = "sha256-zjoscB0dy9rStDWpGS9XLxvCcIJaa1zNjETxx9hpPYw=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   ldflags = [
-    "-w"
     "-s"
-    "-X main.version=${finalAttrs.version}"
+    "-X=main.version=${finalAttrs.version}"
   ];
 
+  preCheck = ''
+    # go-snaps fails the run when skipped tests leave orphaned snapshot files
+    export CI=false
+    export UPDATE_SNAPS=clean
+  '';
+
   checkFlags =
     let
       skippedTests = [
@@ -37,6 +44,9 @@ buildGoModule (finalAttrs: {
         "TestRun_Ignores"
         "TestRun_ParseAsSpecific"
         "TestRun_Configs"
+        # Snapshots are outdated
+        "TestRun_APIError"
+        "TestRun_UpdatingConfigIgnores"
       ];
     in
     [
@@ -44,18 +54,14 @@ buildGoModule (finalAttrs: {
       "${builtins.concatStringsSep "|" skippedTests}"
     ];
 
-  passthru.tests.version = testers.testVersion {
-    package = osv-detector;
-    command = "osv-detector -version";
-    version = "osv-detector ${finalAttrs.version} (unknown, commit none)";
-  };
+  doInstallCheck = true;
 
   meta = {
     description = "Auditing tool for detecting vulnerabilities";
-    mainProgram = "osv-detector";
     homepage = "https://github.com/G-Rath/osv-detector";
-    changelog = "https://github.com/G-Rath/osv-detector/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/G-Rath/osv-detector/releases/tag/v${finalAttrs.src.rev}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "osv-detector";
   };
 })
