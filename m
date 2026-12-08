From: "Nikita Pedorich" <pedorich.n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] recyclarr: replace testVersion with versionCheckHook
Date: Tue, 08 Dec 2026 13:04:49 +0000
Message-ID: <599235.patch.5947ee7d16e8@nixpkgs.nixlore.dev>
In-Reply-To: <599235@nixpkgs.nixlore.dev>
References: <599235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599235/commits/5947ee7d16e8f37a65aea671b3a6e2e629d15e6e
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recyclarr/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
index fc1792e67a45..8325a0e4b035 100644
--- a/pkgs/by-name/re/recyclarr/package.nix
+++ b/pkgs/by-name/re/recyclarr/package.nix
@@ -5,7 +5,7 @@
   buildDotnetModule,
   dotnetCorePackages,
   fetchFromGitHub,
-  testers,
+  versionCheckHook,
 }:
 buildDotnetModule (finalAttrs: {
   pname = "recyclarr";
@@ -39,6 +39,9 @@ buildDotnetModule (finalAttrs: {
   '';
 
   doCheck = false;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
 
   dotnetBuildFlags = [
     "-p:DisableGitVersionTask=true"
@@ -63,11 +66,6 @@ buildDotnetModule (finalAttrs: {
 
   passthru = {
     updateScript = ./update.sh;
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      command = ''RECYCLARR_CONFIG_DIR="$TMPDIR/recyclarr" recyclarr --version'';
-      version = "v${finalAttrs.version}";
-    };
   };
 
   meta = {
