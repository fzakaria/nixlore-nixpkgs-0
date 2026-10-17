From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pre-commit: 4.6.2 -> 4.7.0
Date: Sat, 17 Oct 2026 01:18:53 +0000
Message-ID: <575067.patch.cbf01a7605db@nixpkgs.nixlore.dev>
In-Reply-To: <575067@nixpkgs.nixlore.dev>
References: <575067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575067/commits/cbf01a7605dbd3e9ef06361bbfdbdc602f3ee49d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol medium
---
 pkgs/by-name/pr/pre-commit/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 93de0eb0dfea..d6647ca48472 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
 
   # tests
+  runtimeShell,
   cabal-install,
   cargo,
   gitMinimal,
@@ -27,14 +28,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pre-commit";
-  version = "4.6.2";
+  version = "4.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pre-commit";
     repo = "pre-commit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aCEN9dVz/3lB2gy7U+6dVj3jSM7cmVsstOp+LHvYRsU=";
+    hash = "sha256-iCs3ja53pC0iFmBYIvs2nH6IDgplXd1S5+gXg+Kcbrg=";
   };
 
   patches = [
@@ -89,6 +90,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     substituteInPlace pre_commit/languages/node.py \
       --subst-var-by nodeenv ${python3Packages.nodeenv}
 
+    # These shebangs are embedded in hooks generated during the tests.
+    substituteInPlace tests/commands/install_uninstall_test.py \
+      --replace-fail '/usr/bin/env bash' '${runtimeShell}'
+
     patchShebangs pre_commit/resources/hook-tmpl
   '';
 
@@ -182,10 +187,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_docker_hook"
     "test_docker_image_"
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "test_install_existing_hooks_no_overwrite"
-    "test_uninstall_restores_legacy_hooks"
-  ]
   ++ lib.optionals i686Linux [
     # i686-linux: dotnet-sdk not available
     "test_dotnet_"
