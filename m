From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] pre-commit: migrate version test to install check
Date: Sat, 29 Aug 2026 17:01:54 +0000
Message-ID: <557750.patch.928b61dd4828@nixpkgs.nixlore.dev>
In-Reply-To: <557750@nixpkgs.nixlore.dev>
References: <557750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557750/commits/928b61dd48285b186b2b31d89d6956670feb00e8
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pre-commit/package.nix | 3 ++-
 pkgs/by-name/pr/pre-commit/tests.nix   | 5 -----
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index db0caf0063a4..23e6bc7623f2 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -62,7 +62,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     go
     nodejs
     perl
-    versionCheckHook
     writableTmpDirAsHomeHook
   ]
   ++ (with python3Packages; [
@@ -82,6 +81,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     dotnet-sdk
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   postPatch = ''
     substituteInPlace pre_commit/resources/hook-tmpl \
       --subst-var-by pre-commit $out
diff --git a/pkgs/by-name/pr/pre-commit/tests.nix b/pkgs/by-name/pr/pre-commit/tests.nix
index 2c9de8cbfc6f..309374bbf311 100644
--- a/pkgs/by-name/pr/pre-commit/tests.nix
+++ b/pkgs/by-name/pr/pre-commit/tests.nix
@@ -2,7 +2,6 @@
   gitMinimal,
   pre-commit,
   runCommand,
-  testers,
 }:
 {
   check-meta-hooks =
@@ -38,8 +37,4 @@
         pre-commit run --all-files
         touch $out
       '';
-
-  version = testers.testVersion {
-    package = pre-commit;
-  };
 }
