From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] commitizen: modernize
Date: Sun, 14 Sep 2025 17:48:20 +0000
Message-ID: <442960.patch.d35ec6acd230@nixpkgs.nixlore.dev>
In-Reply-To: <442960@nixpkgs.nixlore.dev>
References: <442960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442960/commits/d35ec6acd230409d1f4c6b1ee029985e9dbdb7b5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commitizen/package.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
index a6c02ab71f05..6d323466d044 100644
--- a/pkgs/by-name/co/commitizen/package.nix
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -7,7 +7,8 @@
   installShellFiles,
   nix-update-script,
   python3Packages,
-  testers,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonPackage rec {
@@ -49,6 +50,8 @@ python3Packages.buildPythonPackage rec {
 
   nativeCheckInputs = [
     gitMinimal
+    versionCheckHook
+    writableTmpDirAsHomeHook
   ]
   ++ (with python3Packages; [
     argcomplete
@@ -59,13 +62,12 @@ python3Packages.buildPythonPackage rec {
     pytest7CheckHook
   ]);
 
+  versionCheckProgramArg = "version";
+
   pythonImportsCheck = [ "commitizen" ];
 
   # The tests require a functional git installation
-  # which requires a valid HOME directory.
   preCheck = ''
-    export HOME="$(mktemp -d)"
-
     git config --global user.name "Nix Builder"
     git config --global user.email "nix-builder@nixos.org"
     git init .
@@ -97,19 +99,15 @@ python3Packages.buildPythonPackage rec {
 
   passthru = {
     updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = commitizen;
-      command = "cz version";
-    };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Tool to create committing rules for projects, auto bump versions, and generate changelogs";
     homepage = "https://github.com/commitizen-tools/commitizen";
-    changelog = "https://github.com/commitizen-tools/commitizen/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
+    changelog = "https://github.com/commitizen-tools/commitizen/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
     mainProgram = "cz";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       lovesegfault
       anthonyroussel
     ];
