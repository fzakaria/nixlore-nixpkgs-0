From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] commitizen: 4.16.5 -> 4.19.3
Date: Thu, 29 Oct 2026 02:32:55 +0000
Message-ID: <580350.patch.0147ed2f1a8d@nixpkgs.nixlore.dev>
In-Reply-To: <580350@nixpkgs.nixlore.dev>
References: <580350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580350/commits/0147ed2f1a8d0eb88a67c25496c7b5a6d8313598
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/commitizen-tools/commitizen/blob/v4.19.3/CHANGELOG.md
---
 pkgs/by-name/co/commitizen/package.nix | 29 ++++++++------------------
 1 file changed, 9 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
index 77411ddb133b..3ca1088fa2f8 100644
--- a/pkgs/by-name/co/commitizen/package.nix
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -10,30 +10,23 @@
   writableTmpDirAsHomeHook,
 }:
 
-python3Packages.buildPythonPackage rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "commitizen";
-  version = "4.16.5";
+  version = "4.19.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "commitizen-tools";
     repo = "commitizen";
-    tag = "v${version}";
-    hash = "sha256-OIaQcdkvLKUgHvlqsVTk9DaIAQUUZiP8BP9z5Xprdfc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ab94id1in6CPturJgqzUO6RTlvcKoL5bLxKrxqI2LKg=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build >= 0.9.17, <0.12" "uv-build"
+      --replace-fail "uv_build >= 0.9.17, < 0.14" "uv-build"
   '';
 
-  pythonRelaxDeps = [
-    "argcomplete"
-    "decli"
-    "prompt-toolkit"
-    "termcolor"
-  ];
-
   build-system = with python3Packages; [ uv-build ];
 
   nativeBuildInputs = [ installShellFiles ];
@@ -44,7 +37,6 @@ python3Packages.buildPythonPackage rec {
     colorama
     decli
     deprecated
-    importlib-metadata
     jinja2
     packaging
     prompt-toolkit
@@ -68,10 +60,11 @@ python3Packages.buildPythonPackage rec {
   ]
   ++ (with python3Packages; [
     argcomplete
-    py
     pytest-freezer
+    pytest-gitconfig
     pytest-mock
     pytest-regressions
+    pytest-xdist
     pytestCheckHook
   ]);
 
@@ -81,8 +74,6 @@ python3Packages.buildPythonPackage rec {
 
   # The tests require a functional git installation
   preCheck = ''
-    git config --global user.name "Nix Builder"
-    git config --global user.email "nix-builder@nixos.org"
     git init .
   '';
 
@@ -95,8 +86,6 @@ python3Packages.buildPythonPackage rec {
     "test_bump_pre_commit_changelog"
     "test_bump_pre_commit_changelog_fails_always"
     "test_get_commits_with_signature"
-    # fatal: not a git repository (or any of the parent directories): .git
-    "test_commitizen_debug_excepthook"
   ];
 
   postInstall =
@@ -117,7 +106,7 @@ python3Packages.buildPythonPackage rec {
   meta = {
     description = "Tool to create committing rules for projects, auto bump versions, and generate changelogs";
     homepage = "https://github.com/commitizen-tools/commitizen";
-    changelog = "https://github.com/commitizen-tools/commitizen/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/commitizen-tools/commitizen/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     mainProgram = "cz";
     maintainers = with lib.maintainers; [
@@ -125,4 +114,4 @@ python3Packages.buildPythonPackage rec {
       anthonyroussel
     ];
   };
-}
+})
