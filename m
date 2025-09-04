From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.nilearn: 0.12.0 -> 0.12.1
Date: Thu, 04 Sep 2025 22:58:12 +0000
Message-ID: <440269.patch.c60fb06eb9c8@nixpkgs.nixlore.dev>
In-Reply-To: <440269@nixpkgs.nixlore.dev>
References: <440269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440269/commits/c60fb06eb9c82d3206d819156a6e30f28dafb6af
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nilearn/nilearn/compare/0.12.0...0.12.1

Changelog: https://github.com/nilearn/nilearn/releases/tag/0.12.1
---
 .../python-modules/nilearn/default.nix        | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/nilearn/default.nix b/pkgs/development/python-modules/nilearn/default.nix
index 95709d26c281..e50d38e1deaf 100644
--- a/pkgs/development/python-modules/nilearn/default.nix
+++ b/pkgs/development/python-modules/nilearn/default.nix
@@ -19,18 +19,20 @@
   packaging,
 
   pytestCheckHook,
+  pytest-timeout,
+  numpydoc,
 }:
 
 buildPythonPackage rec {
   pname = "nilearn";
-  version = "0.12.0";
+  version = "0.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nilearn";
     repo = "nilearn";
     tag = version;
-    hash = "sha256-olA3Yqf+upMJZiwpQp6HDSMxe9OssGLGMdHbZARg0+Y=";
+    hash = "sha256-jUP/gUMUVveX8m2VbyilTsx5OppuYVXH1qKeEfEVajQ=";
   };
 
   postPatch = ''
@@ -39,8 +41,8 @@ buildPythonPackage rec {
   '';
 
   build-system = [
-    hatch-vcs
     hatchling
+    hatch-vcs
   ];
 
   dependencies = [
@@ -55,14 +57,10 @@ buildPythonPackage rec {
     packaging
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTests = [
-    # https://github.com/nilearn/nilearn/issues/2608
-    "test_clean_confounds"
-
-    # [XPASS(strict)] invalid checks should fail
-    "test_check_estimator_invalid_group_sparse_covariance"
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-timeout
+    numpydoc
   ];
 
   # do subset of tests which don't fetch resources
