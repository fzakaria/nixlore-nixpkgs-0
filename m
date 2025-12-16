From: "sudoforge" <no-reply@sudoforge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-bug: enable package tests
Date: Tue, 16 Dec 2025 07:33:08 +0000
Message-ID: <471272.patch.b07524deaa62@nixpkgs.nixlore.dev>
In-Reply-To: <471272@nixpkgs.nixlore.dev>
References: <471272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471272/commits/b07524deaa62b1f62f418188bccdf87b313e5276
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change enables package tests, skipping tests that require the
network.
---
 pkgs/by-name/gi/git-bug/package.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-bug/package.nix b/pkgs/by-name/gi/git-bug/package.nix
index 3a7ac839d093..832e069d171b 100644
--- a/pkgs/by-name/gi/git-bug/package.nix
+++ b/pkgs/by-name/gi/git-bug/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  gitMinimal,
   installShellFiles,
 }:
 
@@ -20,7 +21,24 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  doCheck = false;
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
+  checkFlags =
+    let
+      integrationTests = [
+        "TestValidateUsername/existing_organisation"
+        "TestValidateUsername/existing_organisation_with_bad_case"
+        "TestValidateUsername/existing_username"
+        "TestValidateUsername/existing_username_with_bad_case"
+        "TestValidateUsername/non_existing_username"
+        "TestValidateProject/public_project"
+      ];
+    in
+    [
+      "-skip=^${lib.concatStringsSep "$|^" integrationTests}$"
+    ];
 
   excludedPackages = [
     "doc"
