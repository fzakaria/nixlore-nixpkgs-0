From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] git-remote-codecommit: drop awscli test dependency
Date: Thu, 05 Nov 2026 11:39:21 +0000
Message-ID: <583585.patch.f6b46e3f0f43@nixpkgs.nixlore.dev>
In-Reply-To: <583585@nixpkgs.nixlore.dev>
References: <583585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583585/commits/f6b46e3f0f43ac071e5570785d05983a83f15b17
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

awscli is only used by the tests. git-remote-codecommit itself only
imports it optionally, to load AWS CLI plugins.

Disable those tests so awscli (v1) can be removed.
---
 .../gi/git-remote-codecommit/package.nix       | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/gi/git-remote-codecommit/package.nix b/pkgs/by-name/gi/git-remote-codecommit/package.nix
index 10ec05a8a88c..ea6539a0e5b9 100644
--- a/pkgs/by-name/gi/git-remote-codecommit/package.nix
+++ b/pkgs/by-name/gi/git-remote-codecommit/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   python3Packages,
-  awscli,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -11,13 +10,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pyproject = true;
   disabled = !python3Packages.isPy3k;
 
-  # The check dependency awscli has some overrides
-  # which yield a different botocore.
-  # This results in a duplicate version during installation
-  # of the wheel, even though it does not matter
-  # because it is only a test dependency.
-  catchConflicts = false;
-
   src = fetchFromGitHub {
     owner = "aws";
     repo = "git-remote-codecommit";
@@ -29,15 +21,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dependencies = with python3Packages; [ botocore ];
 
-  nativeCheckInputs = [
-    awscli
-  ]
-  ++ (with python3Packages; [
+  nativeCheckInputs = with python3Packages; [
     pytestCheckHook
     mock
     flake8
     tox
-  ]);
+  ];
+
+  # Requires AWS CLI v1
+  disabledTestPaths = [ "test/context_test.py" ];
 
   meta = {
     description = "Git remote prefix to simplify pushing to and pulling from CodeCommit";
